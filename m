Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797174793;
	b=bLkPQS9K0Tv0TL2mCHi6LjnfFsxKiP7vQBmp4vGic/97Wic644oZm7nfSte8Mp/uNHEl
	 oXBawarcmB6euhdvn1HLRG0NR4bId8Zj4SGZRdcgq3b0PHuEUH3hPWc2CUgvilov3pC3n
	 CPjgmyu0z+QTspZ05kxuTS39FSjETgTXRQ6i7AlLMr2pHc74E2tpimfjrjOndt/r3Yobz
	 h/wXoIqC2wFjrW8AqyTLKk86VgZ2eJcnde7Gy/+orKz/4s4+w83tKf/UlUQcNjw5xhAZF
	 urzHroa2/0rOtzaQW9BAIdcSKr6kNXOF7J15zYn48hM2gGCFQHIFN+GL9RULyl9Kedg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174793;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=NwNdBlWGB3mokO6dZjJVVIS1hbcCGHeTkHnGIsso06o=;
	b=RN2iYjUmCKbPKE3MXbxJwLlEqigCrg78j9qtGc0riVYTpH/fd2QNyp+X0xTo8iCEm/QZ
	 FJKV6HMwpBMiPAHsMrY1YHMtn755d8EXGn1IIcixYxpmihEKljQs3j82Pt3qrF8IEDx2n
	 5XrPODP67uDbPiELvu8xD3uFa7wrNHj6WwurvyQGxHm1zdowEwspUqZm8TECd4oO3A0td
	 cFNNT5bjpRoCrSJO04o4eJitkiHt/0Wd28e8Zdo8735UpzO/UmccbRbxaYTSmAMOgpOLB
	 jxVxHMC2YrSK5rl0FZ7l5JshNtkMxNJYa+WhuK3sa+ltABHIO0SpaNPGEacH9AbNi/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mihYnF87;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA45606A31D;
	Sun, 13 Dec 2026 15:13:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mihYnF87
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797174793;
	b=WpGHaiR2BoU6wxDGkbu1oYXXebidPXNxKJr668aIt4Ae4lC60/JlYecxnhU/rlvKZnuh
	 h51ekHCWaN3kwuMPsQehR7cOjNnoR7EJDaOuWeDGL35gdch9upOadNotvvArD0xQ3W9LN
	 moied+NTP/zyEL9llNYSzcRjzAUC+gSoZhS7zu0H0Xqm8FgTetZWhFwgNCxS3Vgpn3H2l
	 w0g0WQE6BH0/Z7/qoAgXMsxLESLKPhWx5JvsIjgNQnedmBwNyzyG6wCEyjb709V+hAG3f
	 vPKenStTAK92umspsdIoSfqqiWrHIMsBz1aqCAvCLHBrUcOV7dM5gemj0PcSIAv2N3Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797174793;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=NwNdBlWGB3mokO6dZjJVVIS1hbcCGHeTkHnGIsso06o=;
	b=i17DYbjaGFTGYDzjq+x36COCvvgZ02qFsvfpIkp+7MGn65fCXTJw7ew/+W1i88ndIdNX
	 FgCrvBiuFs/xPBAPlcyLeT0LDa/BRSfHymwRgjteGwQz1j4wqoFJL9RLrxG9lB5Hhu6w2
	 KCwb9y6dcNAocnBDuz40dHETpGAHZKuWPh8K2ePKLbD5gBQLBI6co4Mk5Lbhvuv8++ZTT
	 3acu0Axi5tWCQK53kODg24SIPLi8SC2FGNaUQrx4EzQmxoKX0N/w33JmFKPqGGGAc6a6X
	 xdhVClymiHnt3LoQGm/N2RujgxUjDsjX2YnhAtlPVVhaHEVeyNvk+xZHQ7wtwrbJwHw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 55CF91F00936;
	Sun, 13 Dec 2026 15:13:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797174792;
	bh=NwNdBlWGB3mokO6dZjJVVIS1hbcCGHeTkHnGIsso06o=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=mihYnF87j/2woUErOeF5p7DlljXB0khvD/T6aCHr3ahaOca2BJ12uVqFasmjKrxLB
	 n2CbOmWuUraCph6nXyPoIIPM8LUCAO8N2oj5/PN0P0EON9ImSWZjpnBWe1YbZpyk8W
	 iLPiEgSX+X4JOxwr7ICHbYqyNfVO0qlqsaCUOAR0LTtLaztXoBq3j2aZyV8tcx+NhR
	 L2G2eBcpTJ4q7RehRNWdtYflf3cCuTl6nMBkV0IftcaAF064JopiadCv6zM9iQHP8K
	 5NU/+j0vVlxRTkyUFSmhJ1sd7VZ8sg0XLyl/48pDSeesdbMSHmEybyBK2+z1hznroY
	 ubYKKuV/JNGyw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D893C5350D;
	Sun, 13 Dec 2026 15:13:11 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sun, 13 Dec 2026 15:11:14 +0000
Subject: [PATCH 6.12.y] vfio: Reject a second cdev open before mutating
 shared device state
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-vfiocdev-612-v1-1-6136eb503fd4@certik.com>
X-B4-Tracking: v=1; b=H4sIAJG1HmsC/02NTQ7CIBBGr9LMWmqhpBqvYlzAMNgxBgxUoml6d
 0E3Lt/L97NCpsSU4dStkKhw5hgqyF0HOJtwJcGuMqhBTVLJURTPER0VUVFoqQ/HwaPSI0KtPBJ
 5fn3nzjD1UvVvuPx8ftob4dK2WtKaTMImE3BuKlNwS4x30fz+/wO27QOj5LiPpQAAAA==
X-Change-ID: 20261213-vfiocdev-612-414780fc243c
To: stable@vger.kernel.org
Cc: alex.williamson@nvidia.com, alex@shazbot.org, kvm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797174673; l=4265;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=zD81fWpaHjop0kC+3z9957Rna7TZUePvTIY8HIBonKM=;
 b=0QZWFZnNub+ck0D1afLmqdXiJ0xrHeuzP5N6NYmT0EnAtl1AZj8qzExdxaD1+jsgMjz1GE2HL
 hU6PTROVpHrD3btW5gXTvoTwGIt71QsxwwD8o6+WQNtDzPVdfAgd/SR
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Alex Williamson <alex.williamson@nvidia.com>

commit 258ba46543abdd36844f04bba8b4022a5731d873 upstream.

The cdev single-open check lives in vfio_df_open(), which runs at the
end of the bind ioctl, after vfio_df_ioctl_bind_iommufd() has already
updated state shared across all opens: vfio_df_check_token() can set
the PF vf_token and vfio_df_get_kvm_safe() records the caller's KVM
pointer in device->kvm and takes a reference.

A second cdev bind of an already-open device runs both, only to be
rejected in vfio_df_open().  The error path clears device->kvm and
drops the reference, tearing down the current opener's KVM association
and potentially resulting in an unbalanced reference on close or
premature release, while the vf_token remains clobbered.

Move the single-open check into vfio_df_ioctl_bind_iommufd() ahead of
both mutations, so a bind that cannot complete leaves the current
opener's state untouched.  df->group is NULL on this path, so a
non-zero open_count is exactly what vfio_df_open() rejected.  The test
in vfio_df_open() becomes redundant and is removed.

Return -EBUSY rather than -EINVAL here.  The arguments are not invalid,
the device is in use, which could be a transient condition due to a
delayed fput if the prior user is terminated.  This provides
compatibility with the group path, where a group open returns -EBUSY,
and users may choose bounded polling to detect such a transient
condition.

Fixes: 839e692fa4eb ("vfio: Make vfio_df_open() single open for device cdev path")
Fixes: 5fcc26969a16 ("vfio: Add VFIO_DEVICE_BIND_IOMMUFD")
Fixes: 86624ba3b522 ("vfio/pci: Do vf_token checks for VFIO_DEVICE_BIND_IOMMUFD")
Assisted-by: LLM
Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>
Signed-off-by: Alex Williamson <alex.williamson@nvidia.com>
Reviewed-by: Kevin Tian <kevin.tian@intel.com>
Link: https://lore.kernel.org/r/20260911170429.1642480-2-alex.williamson@nvidia.com
Signed-off-by: Alex Williamson <alex@shazbot.org>
[ adapted to 6.12.y: place the guard before iommufd lookup ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.12.y has no VF token check in the cdev bind path, so the guard goes
right before the iommufd lookup, still under dev_set->lock, and
upstream's comment, which describes that token update, is left out.
The later check in vfio_df_open() is removed as upstream does.

Tested on v6.12.121: allmodconfig W=1 builds of
drivers/vfio/device_cdev.o and drivers/vfio/vfio_main.o, base vs
patched, no new warnings. Base and patched kernels boot under QEMU/KVM
and create a VFIO cdev, and the iommufd selftests give the same
per-case results on both; the guest has no assignable device, so the
second-open rejection itself was not exercised.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 drivers/vfio/device_cdev.c | 5 +++++
 drivers/vfio/vfio_main.c   | 7 -------
 2 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/drivers/vfio/device_cdev.c b/drivers/vfio/device_cdev.c
index bb1817bd4ff31..e6bd6fa332801 100644
--- a/drivers/vfio/device_cdev.c
+++ b/drivers/vfio/device_cdev.c
@@ -93,6 +93,11 @@ long vfio_df_ioctl_bind_iommufd(struct vfio_device_file *df,
 		goto out_unlock;
 	}
 
+	if (device->open_count) {
+		ret = -EBUSY;
+		goto out_unlock;
+	}
+
 	df->iommufd = iommufd_ctx_from_fd(bind.iommufd);
 	if (IS_ERR(df->iommufd)) {
 		ret = PTR_ERR(df->iommufd);
diff --git a/drivers/vfio/vfio_main.c b/drivers/vfio/vfio_main.c
index 5dd0d6cea86c1..686e3ba14cfc7 100644
--- a/drivers/vfio/vfio_main.c
+++ b/drivers/vfio/vfio_main.c
@@ -566,13 +566,6 @@ int vfio_df_open(struct vfio_device_file *df)
 
 	lockdep_assert_held(&device->dev_set->lock);
 
-	/*
-	 * Only the group path allows the device to be opened multiple
-	 * times.  The device cdev path doesn't have a secure way for it.
-	 */
-	if (device->open_count != 0 && !df->group)
-		return -EINVAL;
-
 	device->open_count++;
 	if (device->open_count == 1) {
 		ret = vfio_df_device_first_open(df);

---
base-commit: 9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4
change-id: 20261213-vfiocdev-612-414780fc243c

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


