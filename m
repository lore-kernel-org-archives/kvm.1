Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437152;
	b=oopJFUC0HJTZAa4iJyzHFS+JQPM2OQcfGWe/5BUUS9duQlbCfopwukCr2bnSVcBTDJgg
	 p+sIIKnIZKZz0rf6pHDZ++lOXLjHP8Is+w7fQDOd82m9eRFROVwDWvvfxASo46LheZoD0
	 LVjZtrQlTOYUIpMgg2E0l9sOIYfdQLhElhATiyUZPFR6Dk1eHwA5ySawBsSuDk2hU7be2
	 EFMY+NcoIGJ/m/tlMFtxjU+5JBhrLPZPo0fD5oPat8MHz0UJmPsFTT0vMJSU7T0DJlGqb
	 ezSUtG1RbxUIOEJpS/jcZZhazoXW1ltMGMV1VAAnJe3A51t6SUhgoCvNHqe6Fkn0BNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tqO2e5bj/vWrwhTTOUqeUG84pcapNGSWXdGQUABNCUQ=;
	b=UF/G9k1tBfYlA0DzVE6a2UOBzxrGH1KBXEtbh/JLUm9uvJ5+XV2uClVKTmebM1OVoYhn
	 RWlDL6ij0OEdY8D+wEPpQwqMNusYYFIChs81NWpT5SUF1GGz8wV1L2cAAEnUzIJPbTYDC
	 wsYDX4p7d8gbkS5SWeGs9Pxs0dJDtFcvIGKLr7NU9Qs5OeihDitKWxaJU2O1RsXpDY7DQ
	 yeBfnYkxAo+q6Jm3ZQNsSliPtwU5qpZAN6gr0Oc7yQMSCQZbvVuckXUkRjQje2ACk6bsq
	 bp77f124zA7Mavjjf1t743zFWJy9hqD+nuJqWgGwMv4am0bZ4sL5bNsl7CAvAigTW1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfnydbRn;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6461606A333
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 16:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6461606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfnydbRn
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-18818daa3e7so65471c88.0
        for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 08:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437151; x=1798041951; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tqO2e5bj/vWrwhTTOUqeUG84pcapNGSWXdGQUABNCUQ=;
        b=CfnydbRnHT20fDLViY86XwAdr8F/JKgdrGjmLLhZXI5zr++xV4W980UrVyxJYhnYlg
         NTtzyE9lv8D2mJx+OHd7Q2cyLnP+ip1sLDfDwLg4buIPtyLOpYKxjGp9kFQCaWUFMuMh
         LFzOsFKJXZJP7ykclaEkTAeg7V32FZctte0pwTUsf8S3qbAp05qEJzYWiHIrp5mXS7cW
         wYS5Hzp52RlI0RzPIQ01RflQUoFF7mVGDjbjksOpDHbzSj46rnRyINm9k+in1vjl32Cg
         cEqFKvRsXnhW+sWhzEsZmYCJy//EAlrIFOIG0HO1h84H2yHiyoJBx6vGyiOsvmWx9jZt
         Nw3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437151; x=1798041951;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tqO2e5bj/vWrwhTTOUqeUG84pcapNGSWXdGQUABNCUQ=;
        b=kSokyx4ER0JR+8JdL1UlDnHxpP3WlPBZzo/jiDFG8lOagZSMYrlYbQYB+yqcbMsZUd
         /2jHgN5dsP47NQlViREyl1JIpYgCmACQCnvMA34IIWEaOK54E+7hnk0v3NsfyFvnevxz
         fubJvm+GwlpJBvbI6G6VGg7a2KEji+DB2GFhbS6C0PTKlREPcLnEr6aRiwp0GcPYW8ig
         3hjk/7pxCIgA1mHFNfbx/b5IpQwk46mKzijEOyGkFjvFigI/PgV32CXDuQZAejDZVIzw
         PxQNi8TB/hkY3Ue1R4vR6679EL/DZPql3LEdCDDRCeun+MjD601u03hfgzsABftSRX4V
         3SHA==
X-Forwarded-Encrypted: i=1; AL+hErHxVd89qjKrAvs9mBfzRCWWMtKIO3TGAsjpePi7ZkCuGlfXLbP1ukv235VX3DRwGspR0Q4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbbiUyGYk5UDvJNyElHmRP2UVF9TrMOAVTm4EUNwwlaTuPng9d
	d/YrReBFsd/vbjhQij3X0qGie8jEc540QJHoqzLmbbNH3en5DsomE5I+
X-Gm-Gg: AZFdTZfY6LiPYyaPzy9wLunolu4xvS5DxU16DnwQp2vDmMD11e4QOLKWRZfoD3OcyED
	suiSfW7s0K3Vs1g5YyLNYbP/UvlWGYzNGU56a8ESdUQhq97n3JmZQvD7vBN5uswdTLZE58z+IMY
	z73sBMLkCfa0kB2X7mhzqowPU5u9w4nBtKyiS+Um4r6Xum/Ley6hcvpVCwFRWsmmF41oZrBJvAE
	bhLXqzuZlgikrslb607Wn6a6YuQ3eNcfjXEhk33mAGvoGyhM95DuscMgbnoogiDzt5+ytNVawNs
	Y7HH6angfRkshmpbq+uZPcrywhf6drXXZhXuQGvbYS9SPfXA/jsFoLOSgeKwRdKU3tHdksTi/s/
	6DEpxgkatVqblX5DpFy4sGPssjHGn8CtbvKyOSjISv43ciOpVcvHhnkwfQn3KJTNKr9tc7MJd/H
	WgrUumQdtgvYG/wO6qu6NXMw1iYMDGnGbsl3gUG2vbvg9maXsFxbVbLVMmY54+522yhDMxvn6Wi
	48M82gl3swDcJxLYDOIXvCB8QlpQNElvDSFoujsg/uEyT8mf5vAtdvZsHeRnsXW53abnbM+CZMR
	k9WCMaJ4Ak+oJJUHVlhwjvlXJjxQpt1E6O3RvLj60U1zo1kfmccgxf6ZT837VdxYGD0T8pkdgzr
	pjXxqCwduSM0JB9nkfg4BP3LxYpjVsj53LDM=
X-Received: by 2002:a05:7022:b18d:20b0:1b6:161f:b010 with SMTP id a92af1059eb24-1bad169a10emr385444c88.12.1797437150613;
        Wed, 16 Dec 2026 08:05:50 -0800 (PST)
Received: from localhost.localdomain (host86.190-225-170.telecom.net.ar. [190.225.170.86])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm11572203c88.2.2026.12.16.08.05.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 08:05:50 -0800 (PST)
From: Paulneja <paulnejaoff@gmail.com>
To: mst@redhat.com,
	jasowangio@gmail.com,
	michael.christie@oracle.com,
	mkp@kernel.org
Cc: pbonzini@redhat.com,
	stefanha@redhat.com,
	eperezma@redhat.com,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	Paulneja <paulnejaoff@gmail.com>
Subject: [PATCH v2 0/2] vhost-scsi, target: validate T10 PI scatterlists supplied by the guest
Date: Wed, 16 Dec 2026 13:05:31 -0300
Message-ID: <20261216160533.26497-1-paulnejaoff@gmail.com>
X-Mailer: git-send-email 2.56.1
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

With VIRTIO_SCSI_F_T10_PI negotiated, a vhost-scsi guest hands over a PI
buffer with each command, and vhost-scsi maps it into the protection
scatterlist without looking at its layout. The DIF code in the target
core walks that list in tuples of 8 bytes and assumes each entry holds
whole tuples, and the block layer integrity code does not expect a PI
payload that ends in the middle of a tuple.

So a guest can send a PI segment that splits a tuple, through its size
or by crossing a page boundary, and make the host kernel access memory
past the end of a scatterlist entry. What happens depends on the LUN
setup:

 1. An out-of-bounds write in sbc_dif_generate(), for a READ with
    fabric_prot_type set or a WRITE to a LUN with PI.
 2. An out-of-bounds read in sbc_dif_verify().
 3. With an iblock LUN on a disk formatted with PI, where LIO turns PI
    on by itself, a KASAN slab-out-of-bounds read in
    blk_integrity_copy_to_tuple() followed by an endless loop in a
    target_submission kworker on 7.3 and later. On 6.12 and 6.18 it is a
    conditional write past the PI buffer from
    t10_pi_type1_prepare()/_complete() instead.

Patch 1 rejects PI segments that split a tuple in vhost-scsi, where the
untrusted buffer comes in, and fails those commands with
VIRTIO_SCSI_S_BAD_TARGET. That alone stops every malformed request in
the tests below. Patch 2 adds a similar check in target_submit_prep()
for any fabric that passes a protection scatterlist: every entry must
hold whole tuples, and the list must not be shorter than
cmd->prot_length. It is the counterpart, for the protection scatterlist,
of Jia Jia's "scsi: target: reject undersized passthrough data
scatterlists" and does not depend on it.

Affected versions:

The PI mapping goes back to v3.16 (95e7c4341b8e), the READ path to v4.1.
Reproduced under QEMU/KVM on v6.6, v6.12, v6.18, v7.3, 6.12.122,
6.18.68, 7.3.9, v7.4-rc7 and next-20261215.

WRITE with WRPROTECT=0 to a LUN with PI only became affected with
1f5bc40e33d ("vhost-scsi: do not count PI bytes in the data length"),
which is in 7.4-rc2 and in the stable releases above. Before that, such
commands failed the transfer length check, and reverting it on 7.4-rc7
brings that failure back while READ stays affected. WRITE with WRPROTECT
set goes through sbc_dif_verify() and is affected either way.

The code is unchanged in mainline as of d74658b96e25 and in
next-20261215, and the series applies cleanly to d74658b96e25.

Exposure is limited to hosts running vhost-scsi with T10 PI offered to
the guest. QEMU's vhost-scsi "t10_pi" property is off by default.

Backporting:

Patch 2 applies cleanly to 6.12.y, 6.18.y and 7.3.y. Patch 1 uses an
error label that is called revert_iter_get_pages before 7.4. On 6.18.y
and 7.3.y that rename is the only change needed. On 6.12.y the context
differs too. See the note in patch 1.

Testing:

x86_64 under QEMU/KVM, no network, 7.4-rc7 with KASAN and UBSAN. Lockdep
was enabled too, but a lockdep warning that predates this series fires
at VHOST_SCSI_SET_ENDPOINT and turns it off before the test starts, so
it did not cover the test itself. The reproducer is a small userspace
vhost-scsi frontend: it opens /dev/vhost-scsi, negotiates T10 PI and
sends READ(10)/WRITE(10) with malformed and valid PI. A configfs script
sets up the fileio and iblock backends (scsi_debug dif=1 dix=1 for the
latter).

Without the series the out-of-bounds write hits 1000 times out of 1000,
and the test fails 4 of 13 cases on the fabric setup, 1 of 5 on fileio
with PI, and 1 of 6 on iblock, the last one with KASAN and an RCU stall.
With v2, all 24 cases pass, with no KASAN report and no stall. Malformed
PI is rejected without touching memory outside the PI buffer, and every
malformed command now gets a response. Valid PI still works: 1 and 4
blocks, a buffer crossing a page boundary at an aligned offset, PI at
offsets 4 and 59 within a page, PI split over two descriptors, WRPROTECT
checks with a good and a bad guard tag, and reading stored PI back. v1
failed the four cases with PI at unaligned offsets.

Patch 1 alone and patch 2 alone each pass all 24 cases as well. With
patch 2 alone, malformed requests fail with CHECK CONDITION.

The bare metal run described in v1 was done with v1: an x86_64 box with
a distribution 7.3.8 build, where stock and rebuilt unpatched modules
showed the bug on fabric and on fileio with PI, and the patched modules
passed. v2 was tested under QEMU only.

Not tested: architectures other than x86_64, a real guest driver with
QEMU t10_pi=on (the frontend stands in for it), and real PI hardware.

The reproducer went to the maintainers privately with v1.

Changes in v2:

Patch 1 now checks only the length of each PI entry and no longer its
offset, so layouts allowed by VIRTIO_F_ANY_LAYOUT that keep every tuple
whole are not rejected. It also returns -EIO instead of -EINVAL, so the
guest gets a response instead of a descriptor that is never completed.
Both points came from Sashiko's review of v1. The subject changed to
match, since the check is no longer about alignment. Patch 2 is
unchanged. The tests gained valid PI at unaligned offsets, and the
testing notes now say that lockdep did not cover the test, which v1 did
not make clear.

v1: https://lore.kernel.org/r/20261216061103.2950294-1-paulnejaoff@gmail.com

Tool disclosure:

This work was assisted by an LLM. I reviewed the series and the test
results, reproduced the problem under QEMU/KVM and ran the test on bare
metal myself, and take responsibility for the changes.

Paulneja (2):
  vhost-scsi: reject T10 PI segments that split a tuple
  scsi: target: reject malformed passthrough protection scatterlists

 drivers/target/target_core_transport.c | 33 ++++++++++++++++++++++++++
 drivers/vhost/scsi.c                   | 13 +++++++++-
 2 files changed, 45 insertions(+), 1 deletion(-)


base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
