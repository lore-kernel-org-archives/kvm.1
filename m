Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847422;
	b=PsC4DlgWX6rLw9vtbIRMVFuxa3U7hC3FIygIMq3g8joYTULgJnVN9YeuCfi6oOkgTZ0D
	 ZBj9Vcsi+fSBM6LLdWzf7uNSUw6K3PizV/Oz4jcnFFtXKuCmfRdotQltUDU3Tp9KS0WSH
	 sohJXJ3DL+xd6qapAXEEKH9atkWLjY56nBeSm2xUAviZg8XCyWUn9/L99LN0/u6ORPheV
	 QQSzbYKH9swTHc4PxruXTrfOXQ2k5vjslzyUMolnBNWEF5n5L60S44lfpMI9/BFb2czFl
	 U6W/VEn4/oUQPmnCWZ2EpVL1AeAMLyvJyqGcoYzq0Cb2NwalCutvKmNR39Ecn53otVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8gAMKO+bBoKDKwjxX1fSr59h7XZItuue3T5wyjTtfu4=;
	b=3nJxN5O3+Cj5RE5FMSt0T9lrBXaMw8C6/KXFLp5PNL+gcCkXFyvF2iyzGYzT8Zld4Ddq
	 CuOfzHVsOU64C0TN3uAwDPaD3dAXahGffsMoyZk3I2DiQHYgKO/eQWt3WlcfHdXWhHHdq
	 NvEprIeT9U2f+/wRdS+QWWdKl7HbogV22Ynjuc3l60AeBLVjp8wSfR8p6etQLr14NwFa1
	 i11OcAcb6UgwOH7AWX6NLp8bZPee1dvwD6oSNbhVFymUtbuKqE7H3fZBVE99HUWFru6ul
	 AlT5x3qzuZ/zNQcFlY2ca7tTMG9mH0ZWHWB0XBDysEj3++LVxmCuMAP16Ef4WEYUJDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p2O+bHMD;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E2B606A325
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 20:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57E2B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p2O+bHMD
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f07a960666so11449045ad.1
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 12:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796847422; x=1797452222; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8gAMKO+bBoKDKwjxX1fSr59h7XZItuue3T5wyjTtfu4=;
        b=p2O+bHMDxEc3VtWn3VL5wNZS13k/NMg3d+SzxXl8sReTzkE/5hX/ATnuyU/Iu6MsUT
         qLOpEynDIwbNr5ZA6N2NCCsEVAmPkrelFWb1evR4y3o+r1XrVyfJk+T3cfXB2UdzKGnK
         RLL1/jVlgGdVr7Z/NDe8w/7FsjP7yO6GV/IdXfQFSAg740dkEk4NbRwlMlLsU3dOMHXo
         tG5MEDp1lB84xxB6aLUv0DDZv+ppRYCMec0gdBX0tJk1/jAOlRFua76Llhv4yqzFuwkc
         +LrSfrukTzionDmsRzHNPsCkgBQfD8UNhbabL7i+iPyuWZnGLjVrY02+R1xqtlpB9MXq
         4daQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847422; x=1797452222;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8gAMKO+bBoKDKwjxX1fSr59h7XZItuue3T5wyjTtfu4=;
        b=IPYNyYDrITLDjsGi0E7hup2UGF6i30ytkWAZpxRfqh6GGt4YH7ievKcblD7YRTwynB
         RQnnfXHU1rw41tX2DESwk4gXrGk11fyAbmpPz4AKnvCJFX+i5CYX5lKKeY3Kp4cETsqM
         eHZVTOm6rl25x5imvLrmNYgGnymEAV44TWg1i7PSVF6eJTdS8h7IJE2CaR5Rrs+95e4b
         srgHqGFnh/p2c3a8ffwbtyx7NzTG87mIycCL/B7NQpitkiXbgBnVA1sWuRbpkKqOGeOh
         FhbW7+hQw7WnORnB6Puwuxod7xxUpOdFhpvSFklWDclTinnyC7sOneJQEQXHIaO370fD
         WUpg==
X-Forwarded-Encrypted: i=1; AL+hErF3fl7QFMvmy1EpFnPsBL5cm/64PEB9n0+yc7SHl9NVYbWreAwzWZpObOzWV5TzBRD2dSw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHzvgY0LfQwmxhXYUg7cWpI7Db4GQ+/y4ylhG5Nn0lJGDZ+1DT
	oH6UfU1ccdw5L+mIJPhiwDJxqiia8td2rm3hbQV88Omq3FfgWJ4jVjg+4bq78ZU8vVY=
X-Gm-Gg: AZFdTZdvxbJEfE1qT0oNkG/cfIjhaFULk+ZD88DQn4tEhQwCJd4pzsO4rucyPOLCjXz
	aNPeMUyAevVPyPNZ45uAHUVbWEkfcUHyZNfryFxwFbhOO67qAcl//jU4zP4e+By5X9wYtB2S0Sk
	82B6NSL/G0KnL+HLxUlSZLzkOO0ujHgouxQM6qixLlCsrxWaF2dxNt3PZLLMOfm9akYPZ+X6gfX
	MXg2ugHaE5RKL3rxQRIWjVa4M0w6TpG/o0qoocGRNTguV4lrMl10o1oEtGBM60nkqqLeaahFcoT
	Zv3wCHIBJIVnaRnxcpbDMvFNTd0N2xHakqp1CwPqjg+tdwzLdezmYfSSxZ7uXduk58kTZfSwc13
	u1T3m7aBVMVVWFrqEZ7StXDk/7Cgcqk1cvahwPGR4W/UnlpjLHIwmC6WwJdE0DS4TqM/aGOeROb
	bz0hHVhXvzi3vkY1XrkJ9pwZW0tyArBJUpaQ8puSQamBPnFtWkUGYrvxYS3pYE+nuaqVB4gXmfk
	Zb4NaqZrLP2zuv8rRY5sTAap5OYv6P9L90xJFHbLALjcSWlWkHWhRrKiceU0gi+c7cnhD8tewMT
	2r7EzmcsXHIZ4VH8KIU3TaXu6Kzq2n76WEkWg5jHLn7dpLYcwALykQ8=
X-Received: by 2002:a17:902:d481:b0:2ee:1fab:158f with SMTP id d9443c01a7336-2f42c42ac08mr40197345ad.43.1796847421765;
        Wed, 09 Dec 2026 12:17:01 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.17.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:17:01 -0800 (PST)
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
Subject: [PATCH v7 22/24] docs/interop/firmware.json: Add arm-rme firmware feature
Date: Wed,  9 Dec 2026 14:16:25 -0600
Message-ID: <20261209201627.358877-23-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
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

