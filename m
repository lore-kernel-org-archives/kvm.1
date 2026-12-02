Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796250728;
	b=3fwmo4+YF+X0mTXddyJWml/DrFaAbGD6fb2/pQ/WwqAa9v8yy6Rnb8dfN73AleXCGrn1
	 UKBG3CADgWrAAikWHauE3P/3/D5Ira1u4b4eNsktreKjMK6/uvJnIbnNW1t/Jd+/KuwXp
	 UsMzA6M98Hmti5A+6hhJJDib8RBMrXsdcSsO8x3Cr3WrzT9Z7syfln4dB7CIu02HppMGE
	 YfU/bLHpqWQFG9LnUDqxpmgU++JDxWHyixEmu8/wctU+S6wCMkUCKK867i5+PVCFgBtY9
	 2ujhPY42pkrj4EnWluNi4E5vpRT9WXfuguRijYV98nFCf8e6FmyHB4bWcfejgYPqeUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796250728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=s+sGtVcMvL+92cd9+7+dJOovWkFR6gFOLqWfXR/vXZI=;
	b=ZvtjKX4tRNy+nNyxfq0D210D/Ajm00qxpOmxX8qaUkDYK5m6zVhtS5nqwIyI7kAbPfWX
	 4vCHXJ6VDHlDMvS4oyO4l8FluWz1WZp2j8+JmAd/YR4ilQKDAkjShLq1fyq5kURKkYYet
	 ptNzzcHBX6ajTMcdZJzmADiwrW9FHzPjRRQXg/m7v4FAdpkV3WELaexi7UzAJvhGVtovr
	 06RTi7EBGpNqDvnD0Z63q5ANJ9M99M3gFXq5o6B97gEj4DK0pwoS4os3XNY1ZNVqOHU9y
	 q23zay6dageiJfWBXngJVskvE+BtljEHv8I2hDsUq6GrfryUerodRUMjahFYeZS621Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=koN+eKWK;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3032606A32C
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 22:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3032606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=koN+eKWK
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b9c51097e2so5582821b3a.1
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 14:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796250727; x=1796855527; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=s+sGtVcMvL+92cd9+7+dJOovWkFR6gFOLqWfXR/vXZI=;
        b=koN+eKWK5NWxE9XO0H+Ktak2ocgCW9n1jtL0aXTFbpilhnWsU57RmmnsLg2HA2n7Iq
         rJqvDHZPjOj5vDCBG2j/5c0vFd5OtIuRfC/kzomguKmJbY684JQx48qO/hNLCWCM43pR
         R+QjsboJlH6DvS8N7MO++EneTcG7OcH2fYbgLCDuBLiWo8w57b7E4Anw2k8n6RAlI1S9
         woFvPwdAUJ251NHczHmMgw95wK/+6p0Ckinnze0rEQoXz7S+BwSutPlGEjeOht36GaaZ
         nj7eWUvQnsKKyVvdI8XVR6hnhJPu7u8N3T+RwgK8YZ7NwQlrjFwhsEOxtmxYkGEyzRF3
         AtYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796250727; x=1796855527;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s+sGtVcMvL+92cd9+7+dJOovWkFR6gFOLqWfXR/vXZI=;
        b=e0S8eLxaXHxGpqXIXYFuCdO0nkDAC8f+VhEw82O1sBk/ipXEg6BMaOf4x2b7tdKB8X
         0sZCXel4z4rGvDfJxIpTfMcyfcWV6UuEo9ig67090CLDg+pNwB9Jty1FI3Is1WLRIGp1
         nhpnTQvAd94yodf7ncwuYFL0E9EgBv5C+DcFK5GSYiV7uiplmhkC2NgokTXnahezZzP0
         NAaHGsCfJvqRCF/0fGpn+973hIL6xgRdNIjYI2Y9Qkw+j3Gl31OU0nKWVZ5oOvdwXU6I
         b0UgNV3Kbm3B2hSngAEmJnKhK9XwGcERSqPqapaCcldIkD0fb0Ptczv5QdxdRwKr55mv
         sQEg==
X-Forwarded-Encrypted: i=1; AL+hErGy1DTTakLzHJannB5GW1fFGmPh9YN3aRIbBtNhVbB+4JvXsBgM0ooO8Ca73BlM5A/70Fo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/00Omp+pWJ76CZntTxgJQippmP/VuQkftwr0+jXyJCb+9acXSU
	MebRF52vH8Vh6CRAU3+3RourKP7JmAx3FceiJigp3VmeXuKyhNFZhwllhsB9bqlU0A==
X-Gm-Gg: AZFdTZdkkBTQggH3PbMd5ORPXKRMWlObZqXjrilEDUoKR8gWmt3Hxi30kSt4SOmOh6h
	nxHspolQ90yX3u2B9Yh5qEaTYs8tAMkgnQ4rSqDdNJu0Tswm1H8NHZUhOYYAQN/sRvcLnr1PHPc
	JOBrwg95fHA7U4Nr8ybZgjJSiqNRFFdld5vOMkseqcOkRq9j6kjRy4Gffhv/i9JNIwqgoDgPpsy
	7usRLRHTtfMDY4WwinkaMB2ZwXRB3HvyaCdoLl+MUsJc5YpD8C5qJsdVu8cIlUnvpssQhWPoEBj
	aWB63ONQ4U5TWY9fpJcOEhlY9BpqJKof9ePY7qAPA5XI97zCznr/5L0gLpwGUkl9GquCRvOCXJE
	NKHR5WXolNv4k1bgjrG8FkaPlLULgKTKDV10OcRkDDHkx49MDcOwuZgySXKMWWOzd0iLZXzkyo+
	ZSevtvUHv/Q/JT+gdpLWUGbc6HY8ZDhtrtFT+L/uYtWtnig2GF0lHg0EMwTkwvmFIVu/w9s/4er
	iyq4YatANSrt4pu7hL7QpuJpEAWtqmjdysf/pvqM5ltCDHLM8GxAFYQS3TbXmLPMvGewYdnfEik
	obIP9oCBfU+DLkTcsnK18EUgzwwX1sve3wihXgALD6TOrTRbpVJdPCwGz+BJSnAgtbCm7tXJD7+
	RcPTnWc7B9A==
X-Received: by 2002:a05:6a00:4c19:b0:8b5:c1f1:e94a with SMTP id d2e1a72fcca58-8c87d22823dmr34468812b3a.48.1796250726510;
        Wed, 02 Dec 2026 14:32:06 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87344184fsm23013807b3a.35.2026.12.02.14.32.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 14:32:05 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 14:32:04 -0800
Message-Id: <DNALQN7E674P.27T3GS8DA0F3P@google.com>
Cc: "David Matlack" <dmatlack@google.com>, <kvm@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "Sean Christopherson" <seanjc@google.com>,
 "Vipin Sharma" <vipinsh@google.com>
Subject: Re: [PATCH v10 1/2] vfio: selftests: Require -f in setup.sh to
 unbind a bound device
From: "David Matlack" <dmatlack@google.com>
To: "Josh Hilke" <jrhilke@google.com>, "Alex Williamson" <alex@shazbot.org>
X-Mailer: aerc 0.21.0
References: <20261201170849.296378-1-jrhilke@google.com>
 <20261201170849.296378-2-jrhilke@google.com>
In-Reply-To: <20261201170849.296378-2-jrhilke@google.com>

On Tue Dec 1, 2026 at 9:08 AM PST, Josh Hilke wrote:
> Make setup.sh refuse to set up a device that is currently bound to a
> driver other than vfio-pci unless -f is passed. Devices that are unbound
> or already bound to vfio-pci do not require -f.
>
> Validate all device arguments before modifying any device so a refused
> device does not leave partial state behind.
>
> Also add -h to print usage and exit 0, and document -f in
> Documentation/driver-api/vfio-selftests.rst.
>
> Suggested-by: David Matlack <dmatlack@google.com>
> Signed-off-by: Josh Hilke <jrhilke@google.com>

Reviewed-by: David Matlack <dmatlack@google.com>
