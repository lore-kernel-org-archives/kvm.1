Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.6.4.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795895006;
	b=i3weTlZXTDSjKcRDAjEN9+rZ5Y6NOc/DArXr7fdLOOlCIKxPkHOPskDgxMpe32mJ4Jbk
	 t+orDdoUzf9RnS5VTUYxXPZ+QEh4CB4BG9gxtWEY7LyK+86EV+Sy5IDSXlUeluTKvju9d
	 UZ408Vn8Qe1suZNdGqfAzY/bUjU+6Q12WaBFfSbZ5cwrk/Xy3k7/mfc/2AsvwvYmvAqWX
	 LqQA7DS1sR4umQp33RpJc/uTQetBxXNu1oTPM7WAKuwMeqXm8KwuN8eofcR98iKaJKQR6
	 pFdPWcalh1lmkaqxOtGmDaExA8Wi4lynzLNKZb1BjxMNAeLytQJnFxsDbKe94vBqgiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795895006;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=vebmJNPowZVtw1g2FtSrGPfu/e2H82/KArRnB82s9pk=;
	b=1+q4Bj62DQnCOBonYP2+k6ofEju30zXTTJyiNsOQpNRXi0w4XbYDQIzlzaVslZZ/0+YA
	 1f9+fN5BHracjT4CDO+c00d1VGTZ4ZQvg+3wdCEJp7e1SwpohTPLF6g8gd8qnci3p7iCI
	 RA+UUGpYdwm/S6N/WM3jrH5yZQZKwLaSknS8lXe2VMyClfs0HumkSIx8vc3ilAmElXjSj
	 TJTz5rW/XCSx5HzOpNgfFK9RpMbwdz8yoh/JBofV1Uwd5FKUqUPABeNBLciKWliGnXoZQ
	 Q79hD9BUIQbT66IVaXv1fsF9taWq3K9Frm/EDt1BcZz5tO+4l9qRezEKBWWAVN3XOww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=f6rSnBdh;
	arc=none smtp.remote-ip=101.6.4.70
Received: from tsinghua.edu.cn (smtp46.tsinghua.edu.cn [101.6.4.70])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CAE3B606A329
	for <kvm@vger.kernel.org>; Sat, 28 Nov 2026 19:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAE3B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=f6rSnBdh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=vebmJNPowZVtw1g2FtSrGPfu/e2H82/KAr
	RnB82s9pk=; b=f6rSnBdhHwlZsutuu3jZsXuaUhfVRgubTAgLkV5isHFZh8TOsV
	8NR91hcTgR1XtLfdpQHsUn5NvloCHyk/UXejIkmi76p7vq90se3JeYWFgjRpG/fF
	qlgXxyAHGQNLMFcqdaVHAIrmS2NWI/vbWaiV1cYIPbn9vAsndMvZ6p0pQ=
Received: from ubuntu (unknown [183.173.19.62])
	by web4 (Coremail) with SMTP id ywQGZQCXUwHGLgtrS1lmAg--.25996S21;
	Sun, 29 Nov 2026 03:43:18 +0800 (CST)
From: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
To: qemu-devel@nongnu.org
Cc: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>,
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
	"Michael S. Tsirkin" <mst@redhat.com>,
	bin.meng@processmission.com,
	tangtao1634@phytium.com.cn
Subject: [PATCH v2 19/20] tests/functional: add ROCK 5B boot tests
Date: Sun, 29 Nov 2026 03:42:58 +0800
Message-ID: <8cd4501fe456862b5d1a00fa8f41aeff67412811.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
References: <cover.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:ywQGZQCXUwHGLgtrS1lmAg--.25996S21
X-Coremail-Antispam: 1UD129KBjvJXoWxKw1rCw4UKr48CFy5tw1xGrg_yoWxXr4rpw
	4UCr1UKr4xGF18Jr1IkFs7uF4rAw4vkFW7Jr42grZa9wnxJF1Igry5Kr10ka43Xr9Yvasa
	kasYqr4xKFWUCaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUHq14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_JF0E3s1l82xGYI
	kIc2x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2
	z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr1j6F
	4UJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv6xkF7I0E14v26F4U
	JVW0owAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFc
	xC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2z280aVAFwI0_Jr0_
	Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2
	IErcIFxwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVW8ZVWrXwCY02Avz4vE
	14v_WwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14
	v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_GFv_WrylIxkG
	c2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVW8JVW5JwCI42IY6xIIjxv20xvEc7CjxVAFwI
	0_Gr1j6F4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_
	Cr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x0pR0_M
	-UUUUU=
X-CM-SenderInfo: fzn1wj2s6ptxtovo32xlqjx3vdohv3gofq/

From: Chao Liu <chao.liu@processmission.com>

Add tests for both boot methods, direct Linux booting and firmware
booting, and check that the boot flow works for each of them.

Signed-off-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
---
 MAINTAINERS                              |   1 +
 tests/functional/aarch64/meson.build     |   2 +
 tests/functional/aarch64/test_rock_5b.py | 118 +++++++++++++++++++++++
 3 files changed, 121 insertions(+)
 create mode 100755 tests/functional/aarch64/test_rock_5b.py

diff --git a/MAINTAINERS b/MAINTAINERS
index e5360538ec..c0b8723c1d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1074,6 +1074,7 @@ F: hw/timer/rockchip-hptimer.c
 F: include/hw/arm/rk3588.h
 F: include/hw/misc/rk3588-scmci.h
 F: include/hw/timer/rockchip-hptimer.h
+F: tests/functional/aarch64/test_rock_5b.py
 
 SABRELITE / i.MX6
 M: Peter Maydell <peter.maydell@linaro.org>
diff --git a/tests/functional/aarch64/meson.build b/tests/functional/aarch64/meson.build
index f0881bed16..d6b79314e6 100644
--- a/tests/functional/aarch64/meson.build
+++ b/tests/functional/aarch64/meson.build
@@ -11,6 +11,7 @@ test_aarch64_timeouts = {
   'reverse_debug' : 180,
   'rme_virt' : 1200,
   'rme_sbsaref' : 1200,
+  'rock_5b' : 180,
   'sbsaref_alpine' : 1200,
   'sbsaref_freebsd' : 720,
   'smmu' : 720,
@@ -45,6 +46,7 @@ tests_aarch64_system_thorough = [
   'reverse_debug',
   'rme_virt',
   'rme_sbsaref',
+  'rock_5b',
   'sbsaref',
   'sbsaref_alpine',
   'sbsaref_freebsd',
diff --git a/tests/functional/aarch64/test_rock_5b.py b/tests/functional/aarch64/test_rock_5b.py
new file mode 100755
index 0000000000..5789cfb2c2
--- /dev/null
+++ b/tests/functional/aarch64/test_rock_5b.py
@@ -0,0 +1,118 @@
+# Functional test for ROCK 5B SPL, U-Boot and direct Linux boot
+#
+# Copyright (C) 2026 Process Mission
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+from qemu_test import Asset, QemuSystemTest, skipIfMissingCommands
+from qemu_test import exec_command, exec_command_and_wait_for_pattern
+from qemu_test import wait_for_console_pattern
+
+
+class Rock5BMachine(QemuSystemTest):
+
+    ASSET_IMAGE = Asset(
+        ('https://github.com/processmission/qemu-machine-images/releases/'
+         'download/v1.2.0/aarch64-rock-5b-v1.2.0.tar.zst'),
+        'bbec789f25a5e87adb1aeabf58294551d2a26bbf076e0041935f307a9492ce6f')
+
+    UBOOT_PATTERNS = ('U-Boot SPL 2025.01',
+                      'Trying to boot from SPI',
+                      'U-Boot 2025.01',
+                      'SF: Detected xt25f128',
+                      'SF: 12582912 bytes @ 0x400000 Read: OK',
+                      'Starting kernel')
+    LINUX_PATTERNS = ('Booting Linux on physical CPU',)
+    LINUX_APPEND = ('console=ttyS2,1500000n8 '
+                    'earlycon=uart8250,mmio32,0xfeb50000 '
+                    'rdinit=/init')
+
+    def _extract_images(self) -> None:
+        self.require_accelerator('tcg')
+        self.set_machine('rock-5b')
+        archive = self.uncompress(self.ASSET_IMAGE, target='images.tar',
+                                  format='zstd')
+        self.archive_extract(archive, format='tar')
+
+    def _boot_and_login(self, patterns: tuple[str, ...]) -> None:
+        for pattern in patterns + ('rock5b login:',):
+            wait_for_console_pattern(self, pattern, 'Kernel panic')
+        exec_command_and_wait_for_pattern(self, 'root', '# ')
+
+    def _check_guest(self, command: str) -> None:
+        # Split the marker so an echoed command cannot satisfy the check.
+        exec_command_and_wait_for_pattern(
+            self,
+            command + " && printf '\\nROCK5B_%s\\n' OK"
+                      " || printf '\\nROCK5B_%s\\n' FAIL",
+            'ROCK5B_OK', 'ROCK5B_FAIL')
+        wait_for_console_pattern(self, '# ')
+
+    def _check_board(self) -> None:
+        self._check_guest('test "$(uname -m)" = aarch64')
+        self._check_guest('test "$(grep -c ^processor /proc/cpuinfo)" -eq 8')
+        self._check_guest('test -c /dev/ttyS2 && '
+                          'test -d /sys/devices/system/cpu/cpu7')
+        self._check_guest(
+            'test "$(tr -d \'\\000\' < /proc/device-tree/model)" '
+            '= \'Radxa ROCK 5B\'')
+        self._check_guest(
+            "tr '\\000' '\\n' < /proc/device-tree/compatible | "
+            "grep -qx 'radxa,rock-5b'")
+        self._check_guest(
+            "printf 'rock5b-boot\\n' > /root/boot-check && "
+            'test "$(cat /root/boot-check)" = rock5b-boot')
+
+    def _reboot_and_poweroff(self, patterns: tuple[str, ...]) -> None:
+        exec_command(self, 'reboot -f')
+        self._boot_and_login(patterns)
+        self._check_guest('test "$(grep -c ^processor /proc/cpuinfo)" -eq 8')
+        self._check_guest('test ! -e /root/boot-check')
+
+        exec_command_and_wait_for_pattern(self, 'poweroff -f',
+                                          'reboot: Power down')
+        self.vm.wait()
+        self.assertEqual(self.vm.exitcode(), 0)
+
+    @skipIfMissingCommands('zstd')
+    def test_flash_boot(self) -> None:
+        self._extract_images()
+        firmware = self.scratch_file('images', 'u-boot-spl.bin')
+        flash = self.scratch_file('images', 'spi-nor.img')
+
+        self.vm.set_console()
+        self.vm.add_args('-accel', 'tcg', '-m', '2G', '-smp', '8',
+                         '-bios', firmware,
+                         '-drive', f'if=mtd,index=0,file={flash},'
+                                   'format=raw,snapshot=on')
+        self.vm.launch()
+        self._boot_and_login(self.UBOOT_PATTERNS)
+        self._check_board()
+        self._reboot_and_poweroff(self.UBOOT_PATTERNS)
+
+    @skipIfMissingCommands('zstd')
+    def test_direct_boot(self) -> None:
+        self._extract_images()
+
+        self.vm.set_console()
+        # 5 GiB of RAM continues above the peripheral hole at 0x100000000.
+        self.vm.add_args('-accel', 'tcg', '-m', '5G', '-smp', '8',
+                         '-kernel', self.scratch_file('images', 'Image'),
+                         '-initrd',
+                         self.scratch_file('images', 'rootfs.cpio.gz'),
+                         '-dtb',
+                         self.scratch_file('images', 'rk3588-rock-5b.dtb'),
+                         '-append', self.LINUX_APPEND)
+        self.vm.launch()
+        self._boot_and_login(self.LINUX_PATTERNS)
+        self._check_board()
+        self._check_guest('grep -q rdinit=/init /proc/cmdline')
+        self._check_guest('test -d /proc/device-tree/memory@100000000')
+        # Low RAM ends at 0xf0000000, which is 3932160 KiB.
+        self._check_guest(
+            'test "$(awk \'/^MemTotal/ {print $2}\' /proc/meminfo)" '
+            '-gt 3932160')
+        self._reboot_and_poweroff(self.LINUX_PATTERNS)
+
+
+if __name__ == '__main__':
+    QemuSystemTest.main()
-- 
2.53.0

