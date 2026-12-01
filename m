Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145959;
	b=e9TZyq3INUsEn0KlYiInFvMiO7HmuncPfBbmpPIQL/iEdzl1fPMESYnVZ+c/QRPkYWhS
	 huUalzphWgGz3ZECQVRGg3esHD13xb6hD5SgGecgxQZbV57l0NuO2Hx6KUM8FIKZqopmI
	 FX5teqsaZQYHPuU3qWE+b/vAdL3w1m7N1GXcWQXMI6S6vAYB0ayBwvwUCosEzguyFw3lf
	 OZu/uJflshfl6/b+cHLzORbwUISeOcZSINQX5bXvSeYfzp0VxqhV4vo/MnWZsWiqmQ6aG
	 6A1bZMyYRUfojWmexR726Kzhqo+sPnXVGni/z74FcnxY0B8MnOlmTAr2+a60x/WJoSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=YmnWQmIKESe8xqo7Xd3UBvhTFs/9DXqlK5wKWfp/eeQ=;
	b=kQD/Z1KpX+LV7aQ3hr5plCw7R52CpLts2K1eVUmKTv/vKJz0zmdYoG8BSlG1XHfegxwl
	 1cKv7saP068aShhHLBgFEUOx50FRPcrTBUxTGjlugvyziK8XkOOoOkvqCKzIufJgl9koW
	 XwvXdZ7OLtcLvnq/8aUW5OoCPuuLZTzYr7U0izdl7/6MLkO3EYHadA4cWzS5TCuJwKyAd
	 tVml9owXNrIOiSQofPKxneTHyI4P9BbbW31DazfbsHzoHzel2mrHjFeFB2QEUWVjXSrfM
	 yk4bJPJDtAVPpcN13xtABu4S8IZwL9bZEfwr2H1F328YfmPOP0n9QTWdrJuBiAee7ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KrYJTZUm;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F69B606A320
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 17:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F69B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KrYJTZUm
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3869accaac2so7772810eec.1
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 09:25:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796145958; x=1796750758; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YmnWQmIKESe8xqo7Xd3UBvhTFs/9DXqlK5wKWfp/eeQ=;
        b=KrYJTZUmI5/C5ynZZPDs5JQwGqZzULgxd7IKNN/spglwR57F7YNBz9HvJv+h+I4OVo
         anxLjnakdwF6mD75cyNHkKBeKFs4D3CI/5HNZ5d3GaoCmmUETD+Uv2COjpmK3mzjbGOh
         LlNXExRfSmEH0QtX5niN2daZQtivzh84TL6fLgWPYm/7fnCdCuS6X3+/w7Fk+wxu1OK9
         5x59d/zGFFd18a1Ul+dKOjpA7fveTJo6kVELn/0WfD8rOjb5roKHSvH76kBnZBW9s34B
         Tz8Gon/bxeao+LKC2NudlV5VDLbpJScEIpmXhJiF1VB+bFiylhY+10RBbvpAKJf5JaB5
         qXSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145958; x=1796750758;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YmnWQmIKESe8xqo7Xd3UBvhTFs/9DXqlK5wKWfp/eeQ=;
        b=nKNkM5gbwBcCsfXqdfKVi/qA/Mh2aUVn6wLtjBDY2c4/o8sanichg6/8DNbra6FJLH
         7EBDMEhrn57sXN7n8/24a+ZS57tUnHy/FhhgPPjTSj5WNKJ/+2CqHmyjZH4i8xmLWPRs
         zEW66kffrZ0ABcr1dSguWCcmvEsOfBJgEUc9Kpx0fcvsyzaavFsacdpkXZxUGhH8Iwhg
         YHND9MmzA2m2ipOnqCROA7P5Rtiegx/OFwujQHI7GGm0VtvxfqaX1vKC2nCaEhpYQs4h
         FLNeXoBGYpNvidJP+cym4hHdC/IdM6uw8f3Wdf3A25nkl3m6JlxoR+Rak1pDs2C3jpHo
         YNgA==
X-Forwarded-Encrypted: i=1; AL+hErHKYyC4WEOhk1fDx2PQ/qJb9rMyrrOF6wbsj/gvC19ZyWLEF2bTlEOIFBXr+Igi3ePJP44=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ozXi3BC93mVMid+dwJo7SHphnmPVun6vvPwZBPuQ1At9ylaJ7
	4LXpGXuVqO1gyI6QQkYNf1nMlkVqzvfocPLfyyzUZW8nftFBALNn3c12q6JvyViZNN2d/w8Ffc1
	StX/Vm6oWbg==
X-Received: from dybqf1.prod.google.com ([2002:a05:7301:6481:b0:387:14f8:97d1])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:1a85:b0:36a:79cd:12df
 with SMTP id 5a478bee46e88-3856fe5ae43mr36830205eec.9.1796145957841; Tue, 01
 Dec 2026 09:25:57 -0800 (PST)
Date: Tue,  1 Dec 2026 09:25:54 -0800
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201172554.1402224-1-irogers@google.com>
Subject: [PATCH v2] vfio/cdx: Fix missing detach_ioas op
From: Ian Rogers <irogers@google.com>
To: Alex Williamson <alex@shazbot.org>, Nipun Gupta <nipun.gupta@amd.com>, 
	Nikhil Agarwal <nikhil.agarwal@amd.com>
Cc: Jason Gunthorpe <jgg@nvidia.com>, Kevin Tian <kevin.tian@intel.com>, Yi Liu <yi.l.liu@intel.com>, 
	Nathan Chancellor <nathan@kernel.org>, kvm@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

vfio_cdx_ops sets bind_iommufd, unbind_iommufd, and attach_ioas to the
vfio_iommufd_physical_* helpers, but omits detach_ioas. When
CONFIG_IOMMUFD is enabled, __vfio_register_dev() checks
!device->ops->detach_ioas and fails registration with WARN_ON() and
-EINVAL during vfio_cdx_probe() -> vfio_register_group_dev().

Commit 9048c7341c4d ("vfio-iommufd: Add detach_ioas support for physical
VFIO devices") added detach_ioas across the other physical VFIO drivers
while omitting vfio_cdx_ops.

Add the missing vfio_iommufd_physical_detach_ioas callback, found with
Clang's require_explicit_initialization attribute.

Fixes: 9048c7341c4d ("vfio-iommufd: Add detach_ioas support for physical VFIO devices")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Changes in v2:
- Fix the Fixes tag to 9048c7341c4d ("vfio-iommufd: Add detach_ioas
  support for physical VFIO devices") and update the failure description
  to reflect __vfio_register_dev() failing probe with WARN_ON() and
  -EINVAL under CONFIG_IOMMUFD=y (spotted by Sashiko).
- Link to v1: https://lore.kernel.org/r/20261130225358.97751-1-irogers@google.com

Note: Found using Clang's require_explicit_initialization attribute;
an AI coding assistant helped audit call sites, verify Fixes commits,
and draft the changelog.

 drivers/vfio/cdx/main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/vfio/cdx/main.c b/drivers/vfio/cdx/main.c
index 28dc8c825600..8aca3538293d 100644
--- a/drivers/vfio/cdx/main.c
+++ b/drivers/vfio/cdx/main.c
@@ -308,6 +308,7 @@ static const struct vfio_device_ops vfio_cdx_ops = {
 	.bind_iommufd	= vfio_iommufd_physical_bind,
 	.unbind_iommufd	= vfio_iommufd_physical_unbind,
 	.attach_ioas	= vfio_iommufd_physical_attach_ioas,
+	.detach_ioas	= vfio_iommufd_physical_detach_ioas,
 };
 
 static int vfio_cdx_probe(struct cdx_device *cdx_dev)

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.839.g22a8290db9-goog

