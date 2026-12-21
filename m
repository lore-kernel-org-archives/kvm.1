Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822506;
	b=gHHw8jS927fzEveWOfZ5KsIi9LF6leMMVL4R/5PJyffBpsyUT825LHSbM6bW+1OfoMC4
	 jbophfgtzze+WMme7HA5sE7xJGTAA9NACOxjUcRSJXGs0ktdSfucBJdOxYd/zzNzsoUji
	 mNWhAXkIBIYnsdN1CAjM8BUKiGYnptlLTIbR2EYNc8Ila90zN7toLfphku4IcnqFie5ax
	 0syvqoT+6V+8ainHFCqaktOV0+3WLf/lAGc31Z4jAc6xKqQ4qK6fNeoRMZ6Pq/v6/keUn
	 +fpFPkxNLbC/Ynzvc98ftIEFLTZ81voXPhuypReEjxYyDxrGICqAnw+GWT5fBJQwqKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QoEOremTquur9/Ux0yqGC+vNPgP7e/8Z3De4lriP5BI=;
	b=jRFWU+5OX+6rV6xtoqfWVQsNgY77sPbZXYlLrr/zHRgWaYxDwCvnV3MPQGJSMmEY+lTv
	 bO8WAJRQr9mVu5I24yqpjpLWV5eH7rPo761Qrch0bdQTxWuOJCJv6ermmyBoOEySNht79
	 DxhhBXu5yN4ydXYsU/y7ObtbJtRJj1tPp53kwvWW/REkW/m84+GZtXtPsVFa9OxE3SUqA
	 qlAkqBqGF5ZcnteIJddO9htcUooKjImf2ceZaTw2up15wpQg2F4fe5d9mZALqssjGwWT6
	 Jqh0sgyXgVDhsPs6ZqGrqm64zZdIbQjRQLXNasRb+dS1Bb9cTVgl1neuft13shvIH3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y864wC0E;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3C560A2602
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 03:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC3C560A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y864wC0E
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b7c5cd6c67so35023837b3.2
        for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 19:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822505; x=1798427305; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QoEOremTquur9/Ux0yqGC+vNPgP7e/8Z3De4lriP5BI=;
        b=Y864wC0EiCTVyY91BBptxs3+Tka+LAIswnIrDsxBcjxCmR0lvww4JY9dOyIDtvCqq4
         nhzkHJ5qQShon1chPKYemCVS+8mSL46USPGwMgIitjXfFuGLyZ/urqmTQSJan1zc+Hwt
         kR3SSqYmh1Bzj5swm9Ui23P+xgRzt1jFWiMqGerUGihf2xofBgD+m0opkKpfgJTp55oP
         yavf8azLXctslooTlyfXD1UVlcmEoYCEjxK8yPYXIci2RLxJNWCZvCgIAg0qhzNPMBpH
         Rx9nYAKUzWOAS19f3d6LQzpwVbACV/+c/GwCUpUex3WW9gxXugxOoyABL6gJCDGSfzMG
         JD/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822505; x=1798427305;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QoEOremTquur9/Ux0yqGC+vNPgP7e/8Z3De4lriP5BI=;
        b=Kj4UonQ1hPUm0ZyXydDC9QIHReEm0dB4BZgRTbIs00K2X3qSb0nj/ZpM3KnfEYVABY
         SqWXxuqbZN1wMb9Kz2gawtQ8VoebhyXYllIKlKYO71MBg27us6V8Qgcb6Nhk+KwWKKrZ
         IOXxYgmkb4bae9KK6+wJ5oypGNw9MvlB2fGTGLGv4dDiudm4A3BCPHzMlbTR1M/NOuf6
         TTNM9gLDBm282xfdialh+I5+7Rk+niQGLIkQswf/ZJA1HXJpFk185fkj6mDFsqHI7thy
         HpE8csVdG94oX2VEhANSvFgCAIEkMW1WiuY1oTL3+tYunMCgURdAqpMfWt5+vgSJHxxM
         rtgw==
X-Forwarded-Encrypted: i=1; AL+hErG9b9EKam6XKwdhwIE3IE3JL/A3BduRuqbtAUnDo+WUDODBJwebKYAaSs1yRKAwXYf6MfA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbCd1YhSjvjStCBu2LOXLCHqpXmSspmLyxJvFv9Kh899DKLltl
	RAOvX6SCYmn+ldltEYJXbV7cAJk//IG2F9BWA8XxxuV7BhebbR2Tmn+hsV7z47k6
X-Gm-Gg: AZFdTZfCA3QOUzyXzAakqP6OW2njMbdvclVKrkk8BV/PvQtVAbEBdcF7pi/tteOGW+I
	Op6FDKZ0hDOXog0w3oy/xW3aDUWKeSPRd9j3pAnMHGxZQ/m4C7HoXb8//Al+OmCgqxUIqVdhAXx
	mPZmGu+eONQ4UwIUOU6RGM3D3yDAqvDgFH4FbA1PWXgO8uo/JhRp7wSBfh4anEGegzFst79dDw9
	h+CvW43XJmWPhsQM0Rel9Rp9rFMINCbGe8Twl+U4kHNh5r8sT+W3y58BCwZKaXrbmGP0FxdJSZO
	Lx41YiDj64XD96ZNUxObALJn0p4OklVS6kLaK4X5I4RWcnbmIsiimBlqC8nHBLL1eFQQINN/9Wc
	N9ByLpEloByjXYWSqauFAUjQpzbBLPmVo1iNfWMsB9B+kEx6t9MYpPTiFFwXaLEPP5gzZE9Fzqt
	tMPrpC1AxRzf0lonLAiv0GGYcqHEt8sjPp0RTTNbnOVa8xj+Lupy5rLBoKH5jlHu6yfygg9KZG1
	+pfnuNLPdV1VGQJg2MfQCmxiRGBOHkQ6Iz6C6wcOAeGloR1Rgd6TK9SZXyTIkeFfL3TySLdL+3Q
	2CXafHYSb68i7WH8DBj+9MiX0ua73xHzOeDISBbrUlQYt596if9/RgcrI5BSot9L14VD7ucflOC
	U0jZu0Q==
X-Received: by 2002:a05:690c:306:b0:8b4:dc8e:2e6f with SMTP id 00721157ae682-8b8e341349cmr14811207b3.63.1797822504866;
        Sun, 20 Dec 2026 19:08:24 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e86f19sm28530817b3.19.2026.12.20.19.08.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:23 -0800 (PST)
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
Subject: [PATCH 2/2] hisi_acc_vfio_pci: Fix f_pos race in hisi_acc_vf_resume_write()
Date: Mon, 21 Dec 2026 03:08:20 +0000
Message-ID: <20261221030820.2624632-3-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221030820.2624632-1-jameswidner2@gmail.com>
References: <20261221030820.2624632-1-jameswidner2@gmail.com>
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
Base: vfio next f920bde87fe6, on top of patch 1. The two patches do not
depend on each other; this one also applies to vfio next alone.

The overlap was forced in the test; how often it happens by chance was
not measured. Stable: applies with offsets to 7.3.y, 6.18.y, 6.12.y and
6.6.y (patch --dry-run, not built); 6.1.y copies every write to the
start of vf_data, so the race there cannot write past it.

 drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
index 1c1344009..123cbf22b 100644
--- a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
+++ b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
@@ -765,14 +765,19 @@ static ssize_t hisi_acc_vf_resume_write(struct file *filp, const char __user *bu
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

