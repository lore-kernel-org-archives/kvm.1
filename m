Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966913;
	b=QeYTry5Om1WqeMotdtjxq8ZM2BvBAOO8G2oBUF/p6hLPLItRrIINUbVAh2Sbddo529mG
	 gJs3RfKSx4TeyWt2hAhhVXQizUwehm4HwGjqbJLUf8ZC3zcKhQJ0h9tzkkjLbMkYyCIji
	 dMX9KwzBt1pul6Lj1M4hwFEdciH7p5Cmr+8msK60j8mroXaRDCta2RIzZJN34t6hmcwee
	 pVJu6NAe+WpDAoeezEl2LKIvDMpB7vCZALbclViOJe6m+MYAmSZR7QZVNb9bA2WUCsXrf
	 8t/CAlHIOJ4fRApkECq0iLRNt1grNo8cQumT22RHcjczUb16Li15XUrypiazolk2FKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4VEUg5AjYFnYE4undAnSPzqkQexIR1yOwJfocTvWBVM=;
	b=vmhTPxU43/F9TM/VerFbG8dh0wD/q7d3kZrG616FMOO+AKUiOUXLGW6CQw3iR6EFM5PB
	 +1YCAXB8lDkktIWY2Jui1mJ/YBBGhGGbMcVIwWVMpM00KfWk9OfS8ayN26nG2yR+e44vZ
	 MhpuBRqXdLV2UHgasLLJHOzvGi9VBASHEd27i48b8XZbiHMrxhAaU8m46XhqvbQxi/BTe
	 4UKqhkYGnLlQnUlJCzvo7i9e1+DklVtBqnKrmc1ixRe2EDSSy6YYlkpWwMR+40huhB3Zt
	 lVEEhTr9GQjhe+ui+3HjVjL3KbOlAB99y6foELUXVu1JaIf/VQCl0GUc88qoSosh+lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GXaoc5VS;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E94D9606A68C
	for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 19:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E94D9606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GXaoc5VS
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b9149a795dso11152237b3.0
        for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 11:15:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966911; x=1798571711; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4VEUg5AjYFnYE4undAnSPzqkQexIR1yOwJfocTvWBVM=;
        b=GXaoc5VSdpX1A+ZQiBPhfD+oLXdXYOYLWkxBH94ayRJHbqZakxyPT9aIaeoPJN6ouP
         1ZWlmI1NIBviGFoOrL/TsK2Dt4VCZLXFMlyfIvxgi7zOaHLMjL59rdScKxMCvrLgRaxl
         6/hkMhZ+ZN5Hb6DjDicOCdfvfkqH0G1cjgcTo+ZdEAR6ITJ34z1niYWupqgEUnhtqbWQ
         1BONQLi4JB2/KcLbqs9pI+35GRHqYlYp4m5RE6qFhKIXBvu/UmhQoBEYRyJZNdw8sLwp
         +synG8jT2ieEyXHfsc85GFL3MEMUXzfSDr+lvlRjykNt7Zx5go33pqbC7dn6hJjl7NRF
         Tr2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966911; x=1798571711;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4VEUg5AjYFnYE4undAnSPzqkQexIR1yOwJfocTvWBVM=;
        b=fEJA1SmZ47qTLshAKgvpnEfPIPQ8nGsfAy1WNa8O/GDt0ESnMas3yFhsmLolsS9dee
         RgKInr9RF6QoyP3n6/4J2WgyjDOEiw4jEDzNSNsNqOv4houSxzyjBSQV/Kfgs8KNZLc/
         JpkzwaF5cxmE8ekvYHgjEdbs0C8l/GskridCaP+TJo2Gr4Px64ONIzOTQUHRvm3NUwX/
         tTzBlH0wOZY4pzxm5g20YxVQ4fxywgnE84U0gu9oXw1D6SYM/ipZ7m4E6Hql/kj+WfWu
         SibAcbht3LUCuqHFajVETFKLK46pbznQLzH6nC7z06DkY3d3wj1I9tPfN1JZ5o7NFSBJ
         bgLg==
X-Forwarded-Encrypted: i=1; AL+hErFti1rbh1p9K9KgwDbTL7nMRwUf5zlwShDWlB9fdO2/nnM1w8I/pQmT0OnkwQgaj1if9gA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfbzNUuhhfKkovIJzJkPAwBV3c50yMqDl5OxSPld5ni2fmt3OF
	zJRTKKPcCdE9rM63v4F8Q+6Y+CHf32Iz7M2LyhJXEx3HsKpcJYoolQ4O
X-Gm-Gg: AZFdTZew2EGdpeWXsiHsLI3zvqCcfEWHSJvgM6vmDjbZxNRUsJP35WG75oEbd7HA+3f
	RMEC9XZqehplwSrv0i7Hfb6wTSMB1y25sO2brzV4N/0N+IRXCi3eZ2Rm+eaMYNI6SuaiJn6S5hS
	SF2HV4GjX8NjE3iKHz2rrm9t60dP4RyXhEplBREZT5W6MNny3r4iLn4Wxbx21kVfo3qTWf4ywRv
	RMXaeOMBCu2pOD8Xm72hKc4xPMA/Pp7YQfAGT4vRkNTaR0UE37onjjfWpNzi9mBMw5LI5B6Zbir
	p+q0P71KfgoZdilWrcMwKwyD8rzSAZqEOnZP49iL5xQ7M0LKZRM3jfXCyKtK2aYnipknPT5K5cG
	qv0DGxHXCb/1qOAzTFA78Tsoz9du8KjacsHRanAcyJkyt9YdlBFW6efD7pQAfysWRhxY1S1Ni3c
	VoOzXZmkfi9DiSJtk+QtDxa5v4vQVr4fpa5QWc2VsSHWcJ39wN3yOtuXFGc4b3BJxzItQmUPK4w
	leLwTAvLRO6T/FjzqKUSU1bQCI3Gqj+JhqHiIllGo3At35qIC1jOCvIb31n+6qducOWpIhPIz+Q
	02fy0p9u/eUX5I1gVnMBj53VafuXgMbpV03UygU0bub4gxqeZeaCRTQwaPuDdcUya/oiauG6i1Q
	4yz5sQg==
X-Received: by 2002:a05:690c:e650:20b0:8b0:acc6:8e5c with SMTP id 00721157ae682-8b91913e8ebmr9109927b3.9.1797966910947;
        Tue, 22 Dec 2026 11:15:10 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fd34sm50252537b3.2.2026.12.22.11.15.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:15:10 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Longfang Liu <liulongfang@huawei.com>,
	Alex Williamson <alex@shazbot.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Yishai Hadas <yishaih@nvidia.com>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Giovanni Cabiddu <giovanni.cabiddu@intel.com>
Subject: [PATCH v2 2/2] hisi_acc_vfio_pci: Fix f_pos race in hisi_acc_vf_resume_write()
Date: Tue, 22 Dec 2026 19:15:07 +0000
Message-ID: <20261222191507.298582-3-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222191507.298582-1-jameswidner2@gmail.com>
References: <20261222191507.298582-1-jameswidner2@gmail.com>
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

hisi_acc_vf_resume_write() checks f_pos against the size of vf_data
before it takes migf->lock, but copies to vf_data + f_pos after taking
the lock and reading f_pos again. The file is opened with stream_open(),
so the VFS does not serialise writers on f_pos.

Two writes to the same file at the same time can both pass the check
with the old f_pos. The second then copies up to sizeof(struct
acc_vf_data) bytes of the caller's buffer past the end of vf_data, over
total_length and past the end of the migration file structure. The
writer is the holder of the migration file descriptor, normally the
VMM, from two threads or processes.

Since commit be12ad45e15b ("hisi_acc_vfio_pci: Update migration data
pointer correctly on saving/resume") the copy goes to vf_data + f_pos;
before it, every write went to the start of vf_data.

Take migf->lock before the checks, as commit 4ec5e932e636 ("vfio/qat:
fix f_pos race in qat_vf_resume_write()") did for the QAT driver. The
Sashiko automated review bot pointed out the same pattern in this
function in its review of that QAT fix, see the link below.

This finding was researched and validated with substantial assistance
from LLM-based tools, including DeepSeek 4.1 Heretic and Claude Opus
5.5. I have reviewed the submission and take responsibility for it.

Link: https://lore.kernel.org/all/20260608153853.95EE01F00893@smtp.kernel.org/
Fixes: be12ad45e15b ("hisi_acc_vfio_pci: Update migration data pointer correctly on saving/resume")
Cc: stable@vger.kernel.org
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
Changes in v2:
- None.

Base: vfio next f920bde87fe6, on top of patch 1. The two patches do not
depend on each other; this one also applies to vfio next alone.

The overlap was forced in the test; how often it happens by chance was
not measured. Stable: applies with offsets to 7.3.y, 6.18.y, 6.12.y and
6.6.y (patch --dry-run, not built); 6.1.y copies every write to the
start of vf_data, so the race there cannot write past it.

 drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
index 2e477965c..d5c6fc9fd 100644
--- a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
+++ b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
@@ -766,14 +766,19 @@ static ssize_t hisi_acc_vf_resume_write(struct file *filp, const char __user *bu
 		return -ESPIPE;
 	pos = &filp->f_pos;
 
+	mutex_lock(&migf->lock);
+
 	if (*pos < 0 ||
-	    check_add_overflow((loff_t)len, *pos, &requested_length))
-		return -EINVAL;
+	    check_add_overflow((loff_t)len, *pos, &requested_length)) {
+		done = -EINVAL;
+		goto out_unlock;
+	}
 
-	if (requested_length > sizeof(struct acc_vf_data))
-		return -ENOMEM;
+	if (requested_length > sizeof(struct acc_vf_data)) {
+		done = -ENOMEM;
+		goto out_unlock;
+	}
 
-	mutex_lock(&migf->lock);
 	if (migf->disabled) {
 		done = -ENODEV;
 		goto out_unlock;
-- 
2.43.0

