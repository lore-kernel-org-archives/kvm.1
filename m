Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211014;
	b=ohIIM1MRnSBid1WiStxQ6fYSq2i9N1ageqC1OsjQDTDk1T4BrEt4z/Z10S9J07MH61KB
	 Xg2f/cAbLRmiX4oYIcF5RcJMPYoIOyDPFtG1ua/T36juBPMfISw50tL3GQxspUy0byNde
	 hGsIFLBItwYh7sSbJnOgEyHbjp2NElKtwICVxzwKkJvuQjIPz/4fxpYg84/nc5ywIKJXd
	 i3JqADNq4GS2ASiA6CpRclJ8k6ee8/UWadxf41l9HyCf2//2xxFLF5fcF1JoHqzwgWqWg
	 uOsiSQ53ZaypkA0i36Jf1Lyxkd591W61HjnwwSPSsN6rUEYoWFXAmTdNOnhLHwHA21Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=5ICRQx5JjG8JhlmFOZ/HdtLeH1dq2SP8aGOBM/bbrNA=;
	b=GUSqJIUkJYoVnvgIKUpfnWskAzkEsqGBJVqQ7UnfaZXHjkJ1XU2HwtprzSd/QPxnDX0P
	 xJstb4l6wZsXNtthuao/NWJ5cR3vz+aq4/A5DCoC+QuPrUN+GF/8PzuIRVpaVn1uSZj+E
	 c/xd8pYh6Ws9GBqr9AoONLn2nyPrjjmQcVozjOTkXolL0NBKmIYKZrbWXzhkcB+vYquTU
	 ur6jWGpNEiR/AMKHBbXPEHbKgpJTXSqivlXQI+uTrp1AnKX6C6E8BoI9reldKYF8SxQ9O
	 mYt5VWpuJ486Mv8v9UbxhiLTfd0OIt7V0V9OYJAJiQx2iiTAnLkewJcXBhmPjD6P5hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FgHcmK8F;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 072A4606A33F
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 01:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 072A4606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FgHcmK8F
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8615cc92488so3519392a34.2
        for <kvm@vger.kernel.org>; Sun, 13 Dec 2026 17:16:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797211013; x=1797815813; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ICRQx5JjG8JhlmFOZ/HdtLeH1dq2SP8aGOBM/bbrNA=;
        b=FgHcmK8FhuNgueLqwWRbki0jNs45n+9FmR+Y3taN0ndKtUQrchT2JcdfAygz6xDtAW
         bs/AjdTmuc/S16TSA/Hifv5GWlHqVP4nm+qqH0tIilAwDqivZnRg9EXSy8BitMoaV0pG
         YgM1jM1cbRoKaDkanuaZ9xAx3JUG0U9v4qUVy7EtmbtxSaBKp5bAtQo3zxBwcmqN5CC3
         jFzrI7eSaLxu9zYPl9CbizzeuaM3w/P/+MWido0Os/H7G5prIgQLWhNJrC+eJkdtggdI
         ijmqjANW+LtXEC5CS+y7Et+6a92ENTyq7P5mqPE0U3uVafqxNeZr45sxx6NQ9nZsUBzz
         aSww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211013; x=1797815813;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ICRQx5JjG8JhlmFOZ/HdtLeH1dq2SP8aGOBM/bbrNA=;
        b=yYhHIbUP+a4esvXhTIl4A3/freY3FpiW3+s6MvJpLqJeBHDik15YwucDotbLV4hihx
         31ImdqajvPh7WMQS9bSKpN7Q4Gx/BYge/ZQk1fEf9cAyF04BqZfe9+BxJkLQeCApl09w
         SU++aeyjqiMCJ9xPl/ijeY7MPsQBCsEFxivRA4ZibsNRCEKb9PrR/rqGDnWiU7D2JueG
         R7EBf4x+8rzxaTYmjr3YROb8gW7aKWhNj4OJ/OyRR5LfRZ7gZLHJI/26A566nvbZOIf3
         vhM/2OxIK+NRu+AWpYPpKOGAJVShAY/pkgDkj1BpmNlEFsgi7CbLSj1c6Ebwsgi8OQTR
         LIxA==
X-Forwarded-Encrypted: i=1; AL+hErH/vI852mNbyH7DiKs4ZDXgOnabpD9Mgk73EPPW8dbe0wTXfOsApocUSXW3Yom3fWgeLec=@vger.kernel.org
X-Gm-Message-State: APuU4Z+XbEfNX+QQaCYo+ncrh97bdsVyJSJBo4Z5Bnl48kSb6J95te2N
	VTm7eljsF8lKv0d63pbnZERUOsRpDpXiVaH/3rq57PO5qvBbsig62UYls8kFILGTFf+eGPRhCAO
	bmIzwAp2J9cFqXA==
X-Received: from iobdk19.prod.google.com ([2002:a05:6602:1b13:b0:9c3:eac2:1bcf])
 (user=skhawaja job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1522:b0:71b:80a8:27fd with SMTP id 006d021491bc7-71c5fbe157bmr6194025eaf.69.1797211012844;
 Sun, 13 Dec 2026 17:16:52 -0800 (PST)
Date: Mon, 14 Dec 2026 01:16:31 +0000
In-Reply-To: <20261214011648.1324877-1-skhawaja@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214011648.1324877-1-skhawaja@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214011648.1324877-2-skhawaja@google.com>
Subject: [PATCH v9 01/18] liveupdate: Export symbols needed by modules
From: Samiullah Khawaja <skhawaja@google.com>
To: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	David Woodhouse <dwmw2@infradead.org>
Cc: Vipin Sharma <vipinsh@google.com>, Samiullah Khawaja <skhawaja@google.com>, 
	Pranjal Shrivastava <praan@google.com>, David Matlack <dmatlack@google.com>, 
	Robin Murphy <robin.murphy@arm.com>, Kevin Tian <kevin.tian@intel.com>, 
	Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	Pratyush Yadav <pratyush@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Ankit Soni <Ankit.Soni@amd.com>, 
	Nicolin Chen <nicolinc@nvidia.com>, John Starks <dev@jstarks.net>
Content-Type: text/plain; charset="UTF-8"

From: Vipin Sharma <vipinsh@google.com>

Export liveupdate_register_file_handler() and
liveupdate_unregister_file_handler() so live update file handlers can
be registered from modules. iommufd uses them in a subsequent commit,
and it can be built as a module.

Reviewed-by: Samiullah Khawaja <skhawaja@google.com>
Reviewed-by: Pranjal Shrivastava <praan@google.com>
Signed-off-by: David Matlack <dmatlack@google.com>
Signed-off-by: Vipin Sharma <vipinsh@google.com>
[skhawaja: reworded the commit message for iommufd]
Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
Reviewed-by: Lu Baolu <baolu.lu@linux.intel.com>
---
 kernel/liveupdate/luo_file.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/luo_file.c b/kernel/liveupdate/luo_file.c
index 9bda37b0dc4f..de6c7fe6f4fa 100644
--- a/kernel/liveupdate/luo_file.c
+++ b/kernel/liveupdate/luo_file.c
@@ -936,6 +936,7 @@ int liveupdate_register_file_handler(struct liveupdate_file_handler *fh)
 	up_write(&luo_register_rwlock);
 	return err;
 }
+EXPORT_SYMBOL_GPL(liveupdate_register_file_handler);
 
 /**
  * liveupdate_unregister_file_handler - Unregister a liveupdate file handler
@@ -953,6 +954,7 @@ void liveupdate_unregister_file_handler(struct liveupdate_file_handler *fh)
 	luo_flb_unregister_all(fh);
 	list_del(&ACCESS_PRIVATE(fh, list));
 }
+EXPORT_SYMBOL_GPL(liveupdate_unregister_file_handler);
 
 /**
  * liveupdate_get_token_outgoing - Get the token for a preserved file.
-- 
2.56.1.987.g2ec0ab4260-goog

