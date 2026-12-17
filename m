Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543523;
	b=m+/W36Dc0yEVPF4NlJJ4f7rKlG1Y3lXEdcLwES3w3tXbdpM+NzpoFfCgs31GzDTA1Exm
	 4/tuBnKBiiXRjIj6HwJo3/aj0/vr3FEFG+lN5JyR6Z1JUGc7aTDerMtH2uCMDCfMOABzA
	 NWiU3QebaZqqtobPgHFPNa4vEl+yoe7JXKGY2AIV76MiKohmFMMeZnsYKtDTbzQbRVMlL
	 7THSCtriySl/L3/tq/dHMcP2iUoBAZdD3FgIc/uHPqbi2sxDlYaHQC5W8wPmSkDaN5rXb
	 DIPzn6M1yrb0TgnMi1zobyJ4U+bY4bEC71Kyq3NpLTVhNEDuSwK6JjOPZt5OZxt7P6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5441FuHsTE4+VNAAN9IpQ+nxMvPG4b0Qt/NjzEEnxOI=;
	b=sz57bFGcsi9SGNV2S3jdAo4nHDwqcvXCsKbflFaCg9d2VINfJ0tP7+lRl9xZ1ZR6hA2o
	 +N2/KdFKQrIREo3QT8EjhI+AAMJu/4kPjVHPmOlcWpgQh/B1U+rzHr1m4NuiFT0oFcZy7
	 WzKK2Lm3RO70s64aywNh1dGtLVK16ii1SL3RVDTlWuILV+McsKuShRB/DLQGd66W28+Yc
	 Gq1bYxMIMnaB0a4na1Xe1f18LEl7fMpMpu4UldDnHKt+XH7dD6zEtRB2iOlYYqiP5j7I5
	 M8fO+OsN5iC0HZI+ClYBV4N03m9LMml3vyl3y+dX8MnVa5U2NT4AYZhTy4bihrNqzJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=arpiRHl8;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4A2B606A31D
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 21:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4A2B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=arpiRHl8
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b984e34ebaso256939a91.2
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797543522; x=1798148322; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5441FuHsTE4+VNAAN9IpQ+nxMvPG4b0Qt/NjzEEnxOI=;
        b=arpiRHl8bkvh7x7xN3I43sLS2BUE/5eg60nS+FwScZzm0WxbiPkV5ATI9mMy3OoxB8
         rQbA6Lv0SeWTyiQUok59bXO1Uv7q3M3ISvXuAaPToTplWGvcqjYU4vEBQY2veIoPRtF0
         q17KIYGRR3sziuk5ORb7DH4fEe1JVvznFT0EXAhb0a+SwCczbub/BofdLErwEu4dP4Tt
         2zFbp2qYpdBcQxLkBz8s15FnoJ0g+yncYBzX/lcszCyphsxlu38heSofEXnpDdSH4KRB
         81Wvy8Px8vAvYmF065o5by51wtNzJ4A8wN9T3431vFviidYSDAwSHcsfXQvOLP90SN+F
         lDMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543522; x=1798148322;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5441FuHsTE4+VNAAN9IpQ+nxMvPG4b0Qt/NjzEEnxOI=;
        b=Y2MdSWMCoghS8nhewLn3eVYIsVof990yO0QkJYuSwVjs0793JSNO8JOb1vT5rfRxQY
         z6P4paRXzYilf5fNCWq/JJjwyei3K3ZuqMULDNjEDx9m+nZP4eEr5oXHEaAhP14LcRWx
         FW4BlGY+va+9DcwM1Ukw2DzgmMk9gm+8XuZBhXloovdtWqehGvKP1RjN0VdqSIdVIIyM
         pwYTdPXqSes3kH3rPNiSk/AJsdTxrO2W00Th9jjrOP39BAyrgcBDV8bNrDHsq4eu97vy
         qcgDGb5OMHrqaJRgxQGbgNK2VXOwBkLd8ZwaBM8aBgeAXZfjo67p4JiXTKrErXowc3Hl
         RRGg==
X-Forwarded-Encrypted: i=1; AL+hErG/w9KB6+GKwRGQefOiYI5DMBfqtDAE4bsaQxb2sxJKpsD8CVjni+PDD7SA2uszxMyS0XE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2EB/Mvs1RiNASOuyJPZfHXg4efCPqgDlN51tg1UQ43hmBJ2TW
	S3GvL/8k5Pbj2+2k1VodI6T9b1nOTidYHcEhoAVrM4L99BG1o3QBo87QOITDaoVfDno=
X-Gm-Gg: AZFdTZfgdsj+vIzDx0lMqRM+kU+k98YEnYAwn544cOsGR78errmjBj/aZl7xsa6DHjz
	jbv0MWi8bWGNsOsSLpRCPbzzK8zDflM25Tb17AvPJEZ5ZlHJWPOQK86qngb/xWCAUk+L3TnJEm6
	dL7YxJ9Fz+M89jKEAFj0xnxbCLirM4mxWfcYcbRU44ooNBlKaMyXS9+bNj1u8PVxV8Z6newQFXf
	eOEKWLeTp/KWO8VqE0+kbx2xKwTE7CcVqnDJhWkSvccQFic8/r2wXm68K6A3a8VuEDSwk72+ztv
	/B7bfarB/u0GhX7s4837kzMrzWNDIdMGld3rPj/UpSMuRnouRb+sYHQ/I1jGV2hCv2fvcXG3S0l
	8Z7Q4lYj76lXmveMKwimZ6MoFSQgLEbKW4YUKJgZRNa8Ijtb6KozvGCb38uCSp94/Wz2XcGGH7B
	kWpMUIaRXhs+InzTjNBWcIgrg5Fy3upFuI/gjruew/XHnz3MP7o72UhT6P3WbFuIXOXp/t+50jx
	A/7IpYgOpJzVeHUBqlHFu7XUGPkCVODu93w6PZS9kgZHSLm6kDcVWz30CcJqkZwdAa2ILANYMyi
	8SRcsZUl1Guhbxz1kgk5HphFKlInvoocxp3Rco2YrIwoTY2aY7nzn4MNrewPXO7qKKVGuQL54sy
	K
X-Received: by 2002:a17:90b:55ce:b0:3b5:a3:442a with SMTP id 98e67ed59e1d1-3b9702534d2mr2689945a91.40.1797543521967;
        Thu, 17 Dec 2026 13:38:41 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:38:41 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com,
	kchamart@redhat.com,
	pierrick.bouvier@oss.qualcomm.com,
	peter.maydell@linaro.org,
	mst@redhat.com,
	cohuck@redhat.com,
	pbonzini@redhat.com,
	eblake@redhat.com,
	armbru@redhat.com,
	enju.kohei@fujitsu.com,
	lorenzo.pieralisi@linaro.org,
	gshan@redhat.com,
	michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 23/24] hw/arm/boot: Load DTB as is for confidential VMs
Date: Thu, 17 Dec 2026 15:37:56 -0600
Message-ID: <20261217213757.2945959-24-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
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

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

Load DTB without modifications when provided.  That way it is possible
for a verification entity to reconstruct the Realm's initial measurement.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 hw/arm/boot.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/hw/arm/boot.c b/hw/arm/boot.c
index 1e8efada209f..9b3d3558bcbc 100644
--- a/hw/arm/boot.c
+++ b/hw/arm/boot.c
@@ -477,7 +477,14 @@ int arm_load_dtb(hwaddr addr, const struct arm_boot_info *binfo,
     g_autoptr(MemoryDeviceInfoList) md_list = NULL;
     Error *err = NULL;
 
-    if (binfo->dtb_filename) {
+    if (binfo->dtb_filename && binfo->confidential) {
+        /*
+         * If the user is providing a DTB for a confidential VM, it is already
+         * tailored to this configuration and measured. Load it as is, without
+         * any modification.
+         */
+        return rom_add_file_fixed_as(binfo->dtb_filename, addr, -1, as);
+    } else if (binfo->dtb_filename) {
         char *filename;
         filename = qemu_find_file(QEMU_FILE_TYPE_DTB, binfo->dtb_filename);
         if (!filename) {
-- 
2.53.0

