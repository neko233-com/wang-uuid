# wang-uuid

[English](README.md) | 简体中文

UUID 格式校验、版本/变体检查，以及 Wang 内置 v4/v7 生成器的封装。

## 安全 UUID

使用已验证 Wang 核心 Crypto.SecureRandomBytes（777b493d）；
NewSecure()、Version7Secure()、Version7SecureAt(unixMilliseconds:int64)
返回 Result<string,string>，不得回退旧随机或自动重试。
NewSecure 为 RFC9562 v4、122 随机位；Version7Secure 使用宿主 Unix
毫秒墙上时钟（0/不可用失败），Version7SecureAt 显式输入
0..281474976710655 有限48位毫秒；两者精确版本/变体、74随机位，
仅跨递增毫秒前缀字典序，无同毫秒/全局单调或碰撞保证。非法时间戳
未触发熵源，熵失败原样传播。旧 New/V7 兼容既有有种子/不同后端
标识符语义，不能作为安全随机；UUID不是 bearer token/密钥。
Variant 仅8–B返回RFC变体10，其余/非法返回0，修正旧误识别。
IsValid 仍是去除首尾空白的形状校验，而非语义/熵证明。

实际精确 CSPRNG 编译器 d96b5252：根/消费者严格，VM/native 各6/6
（四个旧用例保留、变体修正和新安全工厂）、内部黄金位各1/1；
受影响 WBC1/1。测试宿主0时钟明确失败，另普通 Mac VM/native
真实 Unix 毫秒前缀位于前后采样之间；实际 Kiri Linux x64 静态
网络隔离 PASS，自有容器和临时目录清理。不宣称 Windows 实测、
全平台、单调序列或统计随机安全证明。

0.2 canonical `UuidCodec`: IsValid checks trimmed canonical shape within raw256 characters, not semantic version/variant. Normalize accepts exact canonical or balanced braced UUID after trimming, outputs lowercase canonical or empty on invalid, never arbitrary text. Secure factories unchanged; use checked Result, not legacy New/V7 as a security RNG, and never use UUID as a bearer token. Mac primary f8303 strict root/test/integration and 7/7 tests plus actual local entropy/wall timestamp session passed. Prior native/Linux receipts remain historical.
