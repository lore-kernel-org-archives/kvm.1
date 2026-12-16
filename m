Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401489;
	b=T6/CFnQH9r/V82fxRaJA/OTumz5kKdsRJP4zuo6Q5Ddqcy99WmQw1UHwswIw4aVHwr22
	 Gi+o54SY/B619JhcXzU8TW0VlH1gBQ9zqucDJLfjEasagpYZklauYboCPchXYwB6OI6+r
	 DN+PqoEo//pntK9hyussoTj0yBmNgo+8D8klL6WOJ/3TBae1wYC58z5x8z2uaY2zHmoth
	 ToBYrrCn3/fMqB9n/UgoZowhqiu7X6EtKnaCLeNExFNC7ec2op08JfkczVNCNvyYgzblA
	 Q5XSxcM+Y2nfBLLlIATQ1Lz+TEhZEKj9nx9IL8zQNJD9gNAjAUbN7dvP1lTOB0aZ6LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8cl/eZZipiZgBo3rEZmWiwa5FrYodwcLmXwW83Az+KA=;
	b=YBgytKBsyaspEz51jdXw/JvB30w1AmDKYCPStS9V0y/SA5SY9W2Xo3QuejKEDrQLAUeV
	 AaRp8Kn056iuaxpFsxMkxexri4Zvzxc5ufIrfh6w8SKwem1QCDMBSHvVGXpfIYebNGvmi
	 OiRnS47cPJqHNQUk0i6nbb1eX26ioGa+eTupJKWrzySQTdLUiMg6GpIaYwSOL45x7psUz
	 TTXOijDvfuMQH2/EuQmpLwe4GvPdlTxOkcMNtiWpyq1WrznzBOgvIZZlGutSVLzJlNrSm
	 VFS9SwUzJdjhXCI6/uBq9iqA3O4+D3tw/F6ClPYc4Vinc2GRGXN7HpZQOiP1MLPMcaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PRWDqmki;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADBDE606A324
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 06:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADBDE606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PRWDqmki
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b589050416so2088484c88.0
        for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 22:11:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797401488; x=1798006288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8cl/eZZipiZgBo3rEZmWiwa5FrYodwcLmXwW83Az+KA=;
        b=PRWDqmkiMXYeUjdG8SPMfgQrtjwDFDeLZNpEoKSVPLlwtJZxejX+5aWG636F0WzJUs
         H9jVRo0kvV9HjOhRRrqbUua6SmYvsZSwZnzIpOkm1q1QGdOXvFSfD03+CR4LDYxbjMWB
         0rIKRS9K/3m/Vl+6lC+MULFOw/JCZ5yWeibQwUN7ix7Ybl8LzKVOnEFcaotfwUbgjonf
         7yaboQvi2lzYwdrDUWKyaPpbG0GRGTgfvcC4IeN4FaSDbUEw0uNh7hwLYT+tb4z6tZfo
         tGzsx3cWljvFBrGTBiQeP3LLV8dRgD4gCySbbqxiKKnqAa7gzyRIC4iMsydjLYKGiaHj
         kCiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401488; x=1798006288;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8cl/eZZipiZgBo3rEZmWiwa5FrYodwcLmXwW83Az+KA=;
        b=HijS6vOKWZ6fCuV1a2EHmw86vBh+AZFqn7Xc5Q/+6IaFYy/DNx7XhgL7G/6Nh4LjX/
         shupsoM87wHC2UJNiOuDTXH3AaxWPs/V4qydUqPNHChZuw4JAvd2RzwBb6DNkvvCWqS9
         98cCv35GuBvyPxu1UGrF51U+2iYGRl2aFdHN4W5zpCQLQjzthBSZsnjCkyhzE3H0Z2mu
         kmylLI0x+9dsmvnnmYFTFpMTCaFqiBegVXhOJMf+a3G/705fc+5O5tyD9IPm2Beej5ah
         H9kgtPfEkwasEwRifRYHRP6GWxkaOLAYh7cfhzqdhL5uckx92wPvP/K+j0j+uIRwsCQs
         WBOQ==
X-Forwarded-Encrypted: i=1; AL+hErEVRwgTO5pX6hNmi1P0gz4WFaC45ZZo0fe+yDcwBJ6opdw0duSMWG3mJIAeYYn5NV2asFs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEqCixGPfYgsYfPq5c+n0RdnSkDXWSKUaLkK2zE8YL+Fg2SCI6
	xCONwaZcAXD4wfdC5DbETbpvg1VTiqX9MFbwfDidPwEoHZvLc/KfTfaj
X-Gm-Gg: AZFdTZcfxZc24ds0aG4bRBEBHOqUfThAeKGaR7Stspw7cVtLeVvPYBI3ZvW+wl4RTN0
	KTb1bK1wFuziNDmxta9DPWyr9Aetj4HlR26be/a7BgzKlv/dA5f4l4UDBCSRBzhAEwZVeWNedcy
	47RLffPuvlNW8Oc96x1QV++GU3ZiV0b9+ZW2z3NmYKS/ldi06FJ5PieFN81QZhRW2WRiyfbPO/v
	8WeJQH/SUyeM11Jb/M6RWlP/s1MTknYdhrDth5rnZ6vHwRDJHOQZECEKn/0izYn4N30jbsm1PJ1
	OtHo3twCKAORptEI/chh1nz5MOxf+XHOdurLnD1KZ5s4N0/jQIaZ0xqSPkAZ7qrMrnS/pTPvF5n
	zt4HdyaURMA/dflismmaWCz6Z0C1oVsB/Zb51NIVrlPn9N/NhrIljb5z4lauAzqlirAn8+4W5FD
	0ZxLkz9XqHYKAnU/Leec7mWeexoXEWKSKtXGOIGo4FZgi9o+PdiB4sahQDddqwgBYHezNBn2GJx
	9XTAeupRK+gr2Wu+z6DusVLxZE+L343CIJzgsoSzvQG9INxijVvto9KbrSLho0u9LxBBG1jF+tt
	jpNN9a68mbmLwVmWyOb82xmbsEXhsEqMOOfmTRHN8B+W0U0w/0ZulPj+TW0cMfXjyLkM46r1ciY
	zYXI+yw==
X-Received: by 2002:a05:7022:295:10b0:1b2:366a:e7d1 with SMTP id a92af1059eb24-1b8eee7be5emr1107636c88.32.1797401487735;
        Tue, 15 Dec 2026 22:11:27 -0800 (PST)
Received: from Nidara (host86.190-225-170.telecom.net.ar. [190.225.170.86])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841bdb5csm8669802c88.9.2026.12.15.22.11.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:11:27 -0800 (PST)
From: Paulneja <paulnejaoff@gmail.com>
To: mst@redhat.com,
	Jason Wang <jasowangio@gmail.com>,
	Mike Christie <michael.christie@oracle.com>,
	mkp@kernel.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	Paulneja <paulnejaoff@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] vhost-scsi: reject misaligned T10 PI segments
Date: Wed, 16 Dec 2026 03:11:02 -0300
Message-ID: <20261216061103.2950294-2-paulnejaoff@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216061103.2950294-1-paulnejaoff@gmail.com>
References: <20261216061103.2950294-1-paulnejaoff@gmail.com>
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

With VIRTIO_SCSI_F_T10_PI negotiated, the guest supplies the PI buffer
and vhost_scsi_map_to_sgl() maps it into the protection scatterlist as
is. The alignment check there only covers data segments.

sbc_dif_generate() and sbc_dif_verify() walk that scatterlist in tuples
of 8 bytes and assume each entry holds whole tuples, and the block layer
integrity code does not handle a PI payload that ends in the middle of a
tuple. A guest can pass a PI segment whose offset or length is not a
multiple of 8 and make the host read or write past the end of a
scatterlist entry, or spin forever in the block layer if the LUN sits on
a disk with PI support.

Reject PI segments whose offset or length is not a multiple of the tuple
size. Valid PI, made of whole tuples at aligned addresses, is not
affected.

Found with the help of an LLM. Reproduced, and the fix tested, under
QEMU/KVM with KASAN. Details are in the cover letter.

Fixes: 95e7c4341b8e ("vhost/scsi: Enable T10 PI IOV -> SGL memory mapping")
Cc: stable@vger.kernel.org
Signed-off-by: Paulneja <paulnejaoff@gmail.com>
---
Note for stable: before 7.4, the error label in vhost_scsi_map_to_sgl()
is named revert_iter_get_pages, so a backport needs only that rename.
Tested that way on 7.3.8. On 6.12.y the hunk also needs its context
adjusted by hand.

 drivers/vhost/scsi.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff06a..9c756a6ea 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -28,6 +28,7 @@
 #include <linux/blk_types.h>
 #include <linux/bio.h>
 #include <linux/unaligned.h>
+#include <linux/t10-pi.h>
 #include <scsi/scsi_common.h>
 #include <scsi/scsi_proto.h>
 #include <target/target_core_base.h>
@@ -876,6 +877,13 @@ vhost_scsi_map_to_sgl(struct vhost_scsi_cmd *cmd,
 
 	while (bytes) {
 		n = min_t(unsigned int, PAGE_SIZE - offset, bytes);
+		/*
+		 * sbc_dif_generate()/sbc_dif_verify() expect every PI entry to
+		 * hold whole 8-byte tuples, so reject segments that split one.
+		 */
+		if (is_prot &&
+		    ((offset | n) & (sizeof(struct t10_pi_tuple) - 1)))
+			goto revert_iter_extract_pages;
 		/*
 		 * The block layer requires bios/requests to be a multiple of
 		 * 512 bytes, but Windows can send us vecs that are misaligned.
