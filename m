Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543521;
	b=pMgGsrlBZRgheXWOrXjDK567eqGUyW+hkts7GawSg7Ldh8JZ9kqgARDYUM0CjzOWuXBc
	 TK5KpUCKeRdh9s87h+kBgbkvM8A1/2oqXH/iI8W6TH/DJf5T0Gdk5ZdQoKs3Jq/aa51Ef
	 ckD0qO1yLuaOa38Qi1WBbE9Ld3YMbML35+189sbT6iadzn4msAYSK4SCKNw2MJhmlIkCg
	 ttOSgc/keHhfdpFA4rIwrPupu8WKdxL7cDfvNIAy0XQ/OyQWd0GBvSyD0mJaV4LciJ2UF
	 Drj5EUF4Rxh7lt+cLu4CzhtFkk5cOkwAQCmddge4rb7WPCt6tqH4GnLNsRZsOhpq8Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8gAMKO+bBoKDKwjxX1fSr59h7XZItuue3T5wyjTtfu4=;
	b=Dp/tSfWQknDVQ2yijz9ZXxWAeygJZms9WqQ0w9M93bMPXTKbMMbowPZO0W0Vwhf3GsH2
	 /EaVqVLia5G5gWkSrjRA6cG/U8Ku4wCX3egjnJuu/oxsB5kJ8cGdx5PUoe7v0hBr53gIA
	 phaWaRsqyfi/wNJgP5z4Uqow2+gsPzusQ6BzPd4QZo/1NGgfi5UfE82Q8oBb3tZDayEbG
	 ysCKj2PfREyd3YKk/z0zMVk63hekzv3t5Clnn1VeNRsfYqfQ2NrR710vtRuQ/lz+AcQK9
	 PxSMlUheC4aPdmj1zlUs3PXAgjwmGarM/5EQ6P3JKRVbOX52G/ZOeU89gD7foDfwq3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="zxQcM7m/";
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4583606A334
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 21:38:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4583606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zxQcM7m/
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so896816b3a.0
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:38:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797543520; x=1798148320; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8gAMKO+bBoKDKwjxX1fSr59h7XZItuue3T5wyjTtfu4=;
        b=zxQcM7m/2qvw5Lpyy4bxvwlM/gw74Sr77ewJJVhBTskR+Foq4uZWdRxsA7NKL553eh
         EkrdiDCE5FA8V0KMvdrLG+R2MeQpDLMmXD7bTOMnw/4f5uhZf29FUBTL14HavXRNQH9R
         kQtmwkNkvAJqo/lSfjosZuHNvl4bt6I1SconGGYtyAGJ4MmgN3ahhGnqqZssB8XgH4XX
         hJdY4fwxnhjoKgJx6LFM5Yfe/xhDL0w3ipj/J0N3U/7MIMuFfDrfEWIu9sYo1ZfEk65N
         QsbevKDUmBEbEXKcp5N/m/fDNG9+5r6p8qLGA3zrIuTOTyky2ufz+wLdJBD21iBwSBc/
         1AUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543520; x=1798148320;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8gAMKO+bBoKDKwjxX1fSr59h7XZItuue3T5wyjTtfu4=;
        b=NA5cfdN4lI9D/3IGNzv5hqxNzS5o1NvpcQZeaXoVspy7M277NOvgHJrbL04FVqaBy1
         3AvFu29Sa5vftu6jW5/Wj6+W+/CkDLU6cO+ZYEpTN62dkgEy1O9pnQrHd7vZd8fEx+RT
         /e+pB1nGFDZHrkOur1GQLuv/iDSek8zefNM0MtjYV8dT4SVPagv3z0H1RgX/4RhF0BWA
         ppvi1duNnNN6QM7rlYotvuL00U04lHjJw4/KZ9kv/IILtHy4rDygOoNq0gFsmIAnEZ0x
         fxQdE3dIheQxehMDcEeGbYB3eEsEfYRslNSewjpc1zZvUO2/BWch/Hs9Q7EkagFeeLes
         POZA==
X-Forwarded-Encrypted: i=1; AL+hErEzNfbRJ071sbB4X3aRJe0FCNJVXyaj1wfYM4j9pR65y6n16a8wNO3GnYvKesPZqxMZL9A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGM2bdrYHP5OdCRr60h7Gdyj15N0UNTtqX1llUzN9orILi1bFUg
	NH4C+w+52Aldn/8kk6yolT/sL0Kk/qt435LvqyzxI9Y/PhE5pwzG4I9LWPxje6TPDiw=
X-Gm-Gg: AZFdTZc2hTSRIlf5CxInD/pUCSvIWMNSxajAqby4VVzKn6nq5NaQbjIYvYh19vxDbyq
	Iop65OOwJ9wzVIkgQT4bJP2OdIxMLaRFzlKK0S3vANk+678DxAN6qjzOtuHFw5jOMPYqw/7GGNF
	f8sIWZe9Qs0UVZEDeHNcQ1f9V4X4DzqzouWd7AIIV/g4sJ+9YGqU7S59o0WSDM4t2CjhLZuHGFH
	ffC16vUxOHYgOC+JMQU9Usp1Bt0E9LehvFViP+RJFlZtuoOMxGgNKyXfjSKmFjlV8Q/mir6731I
	Z3hSX8SOVgglWIpv0ALdl+kBNN6eBguxbHB7Xid0WjNgJCQkE33Pbz2zdA99yzS9QFU8HWSuRUY
	SXaWKBQwdAUGqQNsN32K6pjl9OLBCxmiAQxt2M0mMK04ikte/PBtwo9UeUvtA2tIEIgf8BkxP2F
	a9Aj4HxeRqMfpRP8O5Jx/JsY9zv7+PDtKLwXkZylA2tZyZpATS3gr8JBOUvMljP+SSrFDuyn45f
	AmuuGQsvPiXHoclMb0/909t5z/+vY62mOxZ/kcQBE8/vUk3xXpkHeqoTOnzrPWVYxhIPucdnQeC
	ieN2QBY2xS9q3DznpSCelNdQxO5d2184rm6lIr1xbWvlP93KCH5CoyDf/S1taCNpGK+qA6cKI+K
	5
X-Received: by 2002:a17:90a:fc4c:b0:3b9:47bb:511e with SMTP id 98e67ed59e1d1-3b97017a2f9mr2720975a91.32.1797543519918;
        Thu, 17 Dec 2026 13:38:39 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:38:39 -0800 (PST)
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
Subject: [PATCH v8 22/24] docs/interop/firmware.json: Add arm-rme firmware feature
Date: Thu, 17 Dec 2026 15:37:55 -0600
Message-ID: <20261217213757.2945959-23-mathieu.poirier@linaro.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

Some distributions provide packages continaing firmware to be run under
QEMU, such as "qemu-efi-aarch64" or "edk2-aarch64". Those packages also
contain descriptors in /usr/share/qemu/firmware/*.json listing the
firmware features, so that environments like libvirt can figure out
which firmware they can load.

Define an optional feature for arm64 firmware to indicate that a
firmware supports running in a Realm. Firmware implementations need
extra support for running in a Realm, in particular to distinguish
shared from private guest memory.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Acked-by: Markus Armbruster <armbru@redhat.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 docs/interop/firmware.json | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/docs/interop/firmware.json b/docs/interop/firmware.json
index c8bf0ef1a1bf..a5e36de8db6c 100644
--- a/docs/interop/firmware.json
+++ b/docs/interop/firmware.json
@@ -156,6 +156,9 @@
 #     options related to this feature are documented in
 #     "docs/system/i386/amd-memory-encryption.rst".
 #
+# @arm-rme: The firmware supports running in a Realm, under the Arm Realm
+#     Management Extension (RME).
+#
 # @intel-tdx: The firmware supports running under Intel Trust Domain
 #     Extensions (TDX).
 #
@@ -224,7 +227,7 @@
 { 'enum' : 'FirmwareFeature',
   'data' : [ 'acpi-s3', 'acpi-s4',
              'amd-sev', 'amd-sev-es', 'amd-sev-snp',
-             'intel-tdx',
+             'arm-rme', 'intel-tdx',
              'enrolled-keys', 'requires-smm',
              'secure-boot', 'host-uefi-vars',
              'verbose-dynamic', 'verbose-static' ] }
-- 
2.53.0

