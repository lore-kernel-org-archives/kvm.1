Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.101.248.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306606;
	b=vw7R8V8tGGs+1RPPPGGFaTLOY/ZccGKwNMX3PGk2Pvq+k4V+9qZvRnKkgwyqCRC9foT8
	 bFQgFAIgEX5DPqHrrvR82fq/4rl2OQYGkn1jiuWSL+bf0KQ4Vn0ODHd8iXM9EN7gqNk7I
	 OwLkb4ev6gJOxtDwVLnOury8N2scZAitrqU+SH0bJmgdGn5VB+5DwJyIL4/QJ2A7wfLLs
	 LppVsbKjR+vYDjLjGqPzWiOVwPAUJ2zP4zG+k1kJvJF+CXZA6BHNaquOH5ni4QctxisLw
	 He0fh41q+tt1p73s1qm+vH7i56XGcC03XOoKa7ksstrefT5FCXnKMnfcMuXy/uYV8dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306606;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=YsUa4xdVSbJWLrFo+7kpl0ruUvblwyguu9NTrHwcteQ=;
	b=PY9QP3lBcW7GiH6WRetL/53Hq5xxCw43ebp9t88cjhbcfzSWvbXALw5VCOtd3mJzawdz
	 ZO/HI6pNOYywAzWexL4lKZCcXbfnHH6NCvY/b8RmGIDKk4D0Loqzxr4eqh6nmqPx42EyM
	 ijnwbTuJueiqOOM5ubWlfd1rp7FJidWJb3dHBdwlFXB4o2X2cZqLQL/db1PN9gwHPLW34
	 5Hq0XyTInH4MrZBLG4wh32iwj03ydDPZZouOC8/sPmMA+i0cZQAkt41lGaNV2uUVYBU0/
	 mMEX8H/5mgLYnmsJP5vHNPvtCBC1uz2QRlVioGC6BGHfxpf8QSXXBP/uKqo6X0wnwIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=EE9L2ioN;
	arc=none smtp.remote-ip=46.101.248.176
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net (zg8tndyumtaxlji0oc4xnzya.icoremail.net [46.101.248.176])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C1FE4606A33B
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 14:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1FE4606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=EE9L2ioN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=YsUa4
	xdVSbJWLrFo+7kpl0ruUvblwyguu9NTrHwcteQ=; b=EE9L2ioNjxJyH3EFgOwlz
	FwKFb8KYoWTF7pFKjQeiDCBfBnPsrUMUCfSmjft1d9WwmdlXyO+Qk50/+KJegZiT
	cqI/+lK27u8mwBtayuGXkXUNK6/zJkdjLajeRQvVXL7xM5rJsKOd3Pz0oaMvZOJu
	UcrZY5pEowZADagMQqug4I=
Received: from ubuntu (unknown [101.5.155.157])
	by web3 (Coremail) with SMTP id ygQGZQA3242SdhFrYrvpAA--.57140S2;
	Thu, 03 Dec 2026 22:03:00 +0800 (CST)
From: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
To: qemu-devel@nongnu.org
Cc: bin.meng@processmission.com,
	tangtao1634@phytium.com.cn,
	qemu-arm@nongnu.org,
	qemu-block@nongnu.org,
	kvm@vger.kernel.org,
	Peter Maydell <peter.maydell@linaro.org>,
	Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Alistair Francis <alistair@alistair23.me>,
	Kevin Wolf <kwolf@redhat.com>,
	Hanna Reitz <hreitz@redhat.com>,
	Kuan-Wei Chiu <visitorckw@gmail.com>,
	=?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
	Chao Liu <chao.liu@processmission.com>,
	"Michael S. Tsirkin" <mst@redhat.com>
Subject: [PATCH v3 00/22] hw/arm: Add initial RK3588 and ROCK 5B support
Date: Thu,  3 Dec 2026 22:02:34 +0800
Message-ID: <cover.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:ygQGZQA3242SdhFrYrvpAA--.57140S2
X-Coremail-Antispam: 1UD129KBjvJXoWxXr4kCr4UXF4xurWUAF17trb_yoW7JrWfpa
	n8Arn8Grs7Gay3XrWSvF17JF4fX3WkWrW5Cw1xXrW8ArW3KF40kr1DKa1Yga4fXFy3XF15
	AFn2qryrGw47ZFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBGb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x0
	82IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXw
	Av7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48J
	M4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14v26r1q6r43MxkIecxEwVAFwVW5Xw
	CF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j
	6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_GFv_WrylIxkGc2Ij64
	vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_
	Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0x
	vEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jUEfOUUUUU=
X-CM-SenderInfo: fzn1wj2s6ptxtovo32xlqjx3vdohv3gofq/

Hi,

This series adds initial support for the Rockchip RK3588 SoC and the
Radxa ROCK 5B board. It supports booting Linux through U-Boot SPL,
TF-A BL31 and U-Boot from SPI NOR flash, as well as direct kernel boot.

The implementation includes the eight Cortex-A55/A76 CPUs, GICv3,
architectural timers, SRAM, UARTs, and the Rockchip SPI flash controller.
It also models the CRU, GRF, OTP, HPTIMER and CPU power control needed
by the boot software.

Patches 1-5 extend DW8250 and ARM SMC support and add the XTX XT25F128
flash device. Patches 6-17 add the RK3588 SoC, its devices and the ROCK
5B board. Patches 18-20 add GRF, CPU power control and firmware boot
support. Patches 21-22 add functional tests and documentation.

Both boot paths have been tested with Linux 6.12.4, with U-Boot 2025.01
and TF-A v2.12.0 used for the firmware boot path. The included functional
tests cover booting to a Buildroot shell and reboot on both paths, and
poweroff with direct kernel boot.

Comments and suggestions are welcome.

Thanks,
Yifan

Changes in v3:
- Address UART feedback and correct the "Non-secure" spelling.
- Add BL31 boot support with PMU CPU power control and CRU reset support.
- Add GRF support and initialize firmware RAM information from -m to fix
  U-Boot always reporting 512 MiB.
- Rebase onto upstream master at fbb87b0d358a.

Changes in v2:
- Reuse the common UART LSR/FCR definitions in patch 1, as suggested
  by Kuan-Wei Chiu.
- Rebase onto upstream master at 9751c6235807.

v2:
https://lore.kernel.org/qemu-devel/cover.1795893747.git.w-yf22@mails.tsinghua.edu.cn/
v1:
https://www.mail-archive.com/qemu-devel@nongnu.org/msg1243890.html

Chao Liu (20):
  hw/char/dw8250: implement the UART status register
  hw/char/dw8250: expose the baudbase property
  target/arm: report SMCCC v1.1 support
  target/arm: allow machines to handle SMC calls
  hw/block/m25p80: add the XTX XT25F128 SPI NOR flash
  hw/arm: add the Rockchip RK3588 SoC
  hw/timer: add Rockchip HPTIMER boot control
  hw/arm/rk3588: add the unimplemented device map
  hw/arm/rk3588: add the GICv3 interrupt controller
  hw/arm/rk3588: add the UARTs
  hw/misc: add the RK3588 clock and reset unit
  hw/misc: add the RK3588 OTP controller
  hw/ssi: add the Rockchip SPI flash controller
  hw/misc: add RK3588 SCMI server
  hw/arm/rk3588: wire up the SCMI server
  hw/arm: add Radxa ROCK 5B board
  hw/arm/rock-5b: connect the XTX XT25F128 SPI NOR flash
  hw/arm/rock-5b: add firmware booting
  tests/functional: add ROCK 5B boot tests
  docs/system/arm: document the Radxa ROCK 5B machine

Yifan Wang (2):
  hw/misc: add RK3588 general register files
  hw/misc: add RK3588 CPU power control

 MAINTAINERS                              |  23 +
 docs/system/arm/rock-5b.rst              |  90 ++++
 docs/system/target-arm.rst               |   1 +
 hw/arm/Kconfig                           |  16 +
 hw/arm/meson.build                       |   3 +
 hw/arm/rk3588.c                          | 500 +++++++++++++++++++
 hw/arm/rock-5b.c                         | 439 +++++++++++++++++
 hw/block/m25p80.c                        |  20 +
 hw/char/dw8250.c                         |  37 ++
 hw/char/serial.c                         |  21 -
 hw/misc/meson.build                      |   7 +
 hw/misc/rk3588-grf.c                     | 282 +++++++++++
 hw/misc/rk3588-pmu.c                     | 394 +++++++++++++++
 hw/misc/rk3588-scmci.c                   | 589 +++++++++++++++++++++++
 hw/misc/rockchip_cru.c                   | 250 ++++++++++
 hw/misc/rockchip_otp.c                   | 146 ++++++
 hw/ssi/Kconfig                           |   5 +
 hw/ssi/meson.build                       |   1 +
 hw/ssi/rockchip_sfc.c                    | 439 +++++++++++++++++
 hw/timer/meson.build                     |   1 +
 hw/timer/rockchip-hptimer.c              | 115 +++++
 include/hw/arm/arm-smc.h                 |  31 ++
 include/hw/arm/rk3588.h                  |  65 +++
 include/hw/char/serial.h                 |  25 +
 include/hw/misc/rk3588-grf.h             |  22 +
 include/hw/misc/rk3588-pmu.h             |  18 +
 include/hw/misc/rk3588-scmci.h           |  25 +
 include/hw/timer/rockchip-hptimer.h      |  20 +
 target/arm/helper.c                      |  80 +++
 target/arm/internals.h                   |   3 +
 target/arm/kvm-consts.h                  |   5 +
 target/arm/tcg/psci.c                    |  15 +
 tests/functional/aarch64/meson.build     |   2 +
 tests/functional/aarch64/test_rock_5b.py | 123 +++++
 34 files changed, 3792 insertions(+), 21 deletions(-)
 create mode 100644 docs/system/arm/rock-5b.rst
 create mode 100644 hw/arm/rk3588.c
 create mode 100644 hw/arm/rock-5b.c
 create mode 100644 hw/misc/rk3588-grf.c
 create mode 100644 hw/misc/rk3588-pmu.c
 create mode 100644 hw/misc/rk3588-scmci.c
 create mode 100644 hw/misc/rockchip_cru.c
 create mode 100644 hw/misc/rockchip_otp.c
 create mode 100644 hw/ssi/rockchip_sfc.c
 create mode 100644 hw/timer/rockchip-hptimer.c
 create mode 100644 include/hw/arm/arm-smc.h
 create mode 100644 include/hw/arm/rk3588.h
 create mode 100644 include/hw/misc/rk3588-grf.h
 create mode 100644 include/hw/misc/rk3588-pmu.h
 create mode 100644 include/hw/misc/rk3588-scmci.h
 create mode 100644 include/hw/timer/rockchip-hptimer.h
 create mode 100755 tests/functional/aarch64/test_rock_5b.py


base-commit: fbb87b0d358a3e8ab11d59bcdf80ac34c97f6e3e
-- 
2.53.0

