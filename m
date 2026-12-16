Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401482;
	b=Jk92k3wjyy+EIIC0KJH90jNWI8prqf3EkYxuxFBjoRNC5VYm2hRdkLsW33edJnLPb/S8
	 woNm2mHLhgiMr4itTzGDAplRzA6t7uyCehjqMYJca3209SsvxpsfgQJwfIt/9fqrTwzgV
	 BbVj1u2ByZOEsAnDvdD+IRklhPJA3puAS0nsW72W/vSrFSmv/kA/7yyw/yXxK2qtgM6zV
	 Bhz/7FYRNgPKDRcseufaW6sSSSGWYBoSHu7F7zK4LyVLvVORo1wutOobGv/C4iKoqSIT9
	 prbeMyet9CHLzQUwl1wzdvS9AqcV+NavzZU2AZIap2mKh5YQq4IaC1bVbnpuoWVKCCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lL0mP8EeV8M48/X5MdxCl6fsLvy3JpI3Uh+NFtPF0fk=;
	b=w/srTE9F+4qwPSa965m+MqL5C9Pi3JQo98C0tlxJjcVampnnAbJ/7pZAmnN7iFQzla9f
	 xpQUyE06E8jMAtMxbHRCxwh3Mr+YvWdZ3OBwvDrmNPENj0tVCvn8k4THk9uFt+5lTesgJ
	 ZeyyyjrVNFlWUnC32qsZV9NY9yx4fiBvbrVi/e56clD2eofxCnQ1qUEoMyXXkMGWNbCCO
	 aG2SqaOnY6Lm2RkJoVCRlGZpJztXLMj+JKQR7cnSyJguQMn/Li3ojr6pFJIbNSIkp6HJm
	 z6/bg0HUbQkarXYGNiRib4KQ7Ae8spbFmDh8em5nm6fqLv5w2cbcZd/fN6SL+rJqvvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gUySMYcY;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EBE6606A321
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 06:11:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EBE6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gUySMYcY
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ffcf1681so2056790c88.1
        for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 22:11:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797401480; x=1798006280; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lL0mP8EeV8M48/X5MdxCl6fsLvy3JpI3Uh+NFtPF0fk=;
        b=gUySMYcYyjj04qIBwds24TRrVdSV+3zJfNukZLZW1qchlOJzkekz+s7TdV++dOutPB
         0eIqTVLfzIjM2LCnA48a1dd0eJ0Mfi43DM2r3D15vc6+ftScs3evMZxmYj9gAI1tG/sg
         R104NO+ho2Sf3fBRbZC6jgayPHnsv59dMsz408JYHMrhrdrE/nYjRj9kFba/Qwp+RCmW
         Obdr+tG6sMISJwH4aek4y+R1sdIIIM9IAfnKFM5uJ4QgjquDhEKrJiZgbDyN6s+dAeHg
         h7y7hL5JtV/YP3iyniEyFDOM3umN1m3XKuQ5enIJTSl3TMqEBMd/koyIpFq0+fBV3QLp
         sMWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401480; x=1798006280;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lL0mP8EeV8M48/X5MdxCl6fsLvy3JpI3Uh+NFtPF0fk=;
        b=1vr21kthIZW2eMf4nDmWb+cB+oiKNFv9fR/P/zdxnnrB7dLU0yLrYS5vqI9Pvw2TbE
         xk9Xx4OqAsvXRgDp3DBak7gTj1U1lwmN6sFXcp0eOgA79tSS7GLC7RAGHigrgvEleZEM
         zqty9NcH1Bh+40EMUL4QCe2RqIHhO4vzlvujqN6vag2uRa93CX0GjtKijIKPm/9VsYki
         q7gDAofZF/lbNGLQC/HvpRie9UptBjGdVk2IzJyQA/03cbmiJlE2IizKuUhsHYK5akV8
         KVGwUGnRxBKfhjDvY9+4kuZtTrAhj7tukgVMAy4hun0R3PfXFF2Rdnjwi6GMspm5IjXI
         3sRA==
X-Forwarded-Encrypted: i=1; AL+hErGbmlUDMQb3/XhypVlrICW2uP9AZ4sg0s/ggTsZTSZGqUNiIuoLd3rEjZGHOJ8+SLU8fTo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHz8FeXPE585wYBD64Lfn1J7AR/9+2MrRFnGuEpqpDVP82rMVTY
	kSVfb3lvXGLEVBgXxo8uOH+gnJR/JgV4Er2QKZBmhztxfAU91EwYH7db
X-Gm-Gg: AZFdTZe50hCHvN66NwiGbYENORNqX3NGxvhEM3JLjB6CKnNMZUOvKIK+sG780IY/cUa
	+StoAFZ58yemr0r/8ntDnWOXAaK1ivTGaOpd8It0PFkUpiSeWYyWMCBtlqzqThvCLBNk7E+NVhe
	9gDK6kZIMLfgeX5qb4c/kGb5tFWPLgMctQrwf1Bx/EGccaIbntNYWYoqtVnqX25L/hwD4amd7Bf
	KQQDOAmeNfYGLVtXSOsRHhxGKbrHRQaYdTUw4nBrHiD8ErG7/a18cWd+U+fnXmLNFgkAe5Hj204
	LLgYx7KZtO5Yx9N1R8azGor61DJIT3tc4LkoYrFVZf5BlhH7Kz2fkByqeRVK7mq9fwCVgNUIlYn
	W5uAr0WPXma2W+I4+dNtE8XFC99ugUxqZQ5RRcPQA47WulA9QpZLbaz2tfHxvmKPl+bHJuqcfVG
	cI2YoSLMXf5XZoT72ThFgMuPQGljAM+vHxMIL5J5DkBg/u01wItUvqb2k916qRAI4qjgcJ3GzRH
	HlfWrfRs1a5T0eIrMUCoXogAEy3G9ehxpXIDiCZDj37OHBM7spBiYx1ZaZ9iTH05QvDymTqGWmx
	gWvlfwI5lgIWV8GuD2Qixw+Ol1G2y38YtPyQpUmKV8v9iy31OHdDeX2lAko7Z9rjQ2VzZWcQa8w
	dhvUDG05lP7T8GVOVbNEV+Jv9Grc=
X-Received: by 2002:a05:701b:2401:b0:1b3:a89c:c456 with SMTP id a92af1059eb24-1b85744c72emr1684055c88.6.1797401480063;
        Tue, 15 Dec 2026 22:11:20 -0800 (PST)
Received: from Nidara (host86.190-225-170.telecom.net.ar. [190.225.170.86])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841bdb5csm8669802c88.9.2026.12.15.22.11.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:11:19 -0800 (PST)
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
	Paulneja <paulnejaoff@gmail.com>
Subject: [PATCH 0/2] vhost-scsi, target: validate T10 PI scatterlists supplied by the guest
Date: Wed, 16 Dec 2026 03:11:01 -0300
Message-ID: <20261216061103.2950294-1-paulnejaoff@gmail.com>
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

So a guest can send a PI segment whose size or offset is not a multiple
of 8 and make the host kernel access memory past the end of a
scatterlist entry. What happens depends on the LUN setup:

 1. An out-of-bounds write in sbc_dif_generate(), for a READ with
    fabric_prot_type set or a WRITE to a LUN with PI.
 2. An out-of-bounds read in sbc_dif_verify().
 3. With an iblock LUN on a disk formatted with PI, where LIO turns PI
    on by itself, a KASAN slab-out-of-bounds read in
    blk_integrity_copy_to_tuple() followed by an endless loop in a
    target_submission kworker on 7.3 and later. On 6.12 and 6.18 it is a
    conditional write past the PI buffer from
    t10_pi_type1_prepare()/_complete() instead.

Patch 1 rejects misaligned PI segments in vhost-scsi, where the
untrusted buffer comes in. That alone stops every malformed request in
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

x86_64 under QEMU/KVM, no network, 7.4-rc7 with KASAN, lockdep and
UBSAN. The reproducer is a small userspace vhost-scsi frontend: it opens
/dev/vhost-scsi, negotiates T10 PI and sends READ(10)/WRITE(10) with
malformed and valid PI. A configfs script sets up the fileio and iblock
backends (scsi_debug dif=1 dix=1 for the latter).

Without the series the out-of-bounds write hits 1000 times out of 1000,
and the test fails 4 of 11 cases on the fabric setup, 1 of 4 on fileio
with PI, and 1 of 5 on iblock, the last one with KASAN and an RCU stall.
With it, all 20 cases pass, with no KASAN report and no stall. Malformed
PI is rejected without touching memory outside the PI buffer, and valid
PI still works: 1 and 4 blocks, a buffer crossing a page boundary at an
aligned offset, PI split over two descriptors, WRPROTECT checks with a
good and a bad guard tag, and reading stored PI back.

I also ran it on bare metal: an x86_64 box with a distribution 7.3.8
build whose drivers/vhost and drivers/target match v7.3.8. Only the
cases whose out-of-bounds accesses stay inside the test's own hugepage
ran there, so no iblock. Three module sets: stock vhost_scsi and
target_core_mod, both rebuilt from v7.3.8 without the series, and both
rebuilt with it (patch 1 with the label renamed). Stock and rebuilt
unpatched behave the same, failing 4 of 11 on fabric and 1 of 4 on
fileio with PI, so WRITE with WRPROTECT=0 is affected on that stable
kernel as shipped. With the series everything passes and dmesg stays
clean.

With both patches, malformed requests are dropped by patch 1 like any
other vhost-scsi mapping failure and never reach the target core. Patch
2 alone, with vhost-scsi unpatched, also passes all 20 cases, and
malformed requests then fail with CHECK CONDITION.

Not tested: architectures other than x86_64, a real guest driver with
QEMU t10_pi=on (the frontend stands in for it), and real PI hardware.

I'm not posting the reproducer here. I'll send it to the maintainers
privately.

Tool disclosure:

This work was assisted by an LLM. I reviewed the series and the test
results, reproduced the problem under QEMU/KVM and ran the test on bare
metal myself, and take responsibility for the changes.

Paulneja (2):
  vhost-scsi: reject misaligned T10 PI segments
  scsi: target: reject malformed passthrough protection scatterlists

 drivers/target/target_core_transport.c | 33 ++++++++++++++++++++++++++
 drivers/vhost/scsi.c                   |  8 +++++++
 2 files changed, 41 insertions(+)


base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
