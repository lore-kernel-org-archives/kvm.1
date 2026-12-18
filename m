Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594550;
	b=o4RlWChEoLXjC98yFJwLRO4Y7Xsh5ebzbeBKtM71c54O71LknPLPTk7V5GzUMHETmdFN
	 TXfWObWiF19TuUX2ub/55XWH1lqzo+PVhpafcBzhDT2mrtgf44b0CEfQ/Pqvh+z+x9wXj
	 FY1uPZWzSPzgoiQaa9UzemLe9ipMXLnCvIPmp5XR0V3PxFOzKV2+tBMF7uk4XwxwwJCOX
	 fgtcUTO6Syzhb+LqLVU6Pm5PtCCZqqwEMHIf0rNd16NEiSYEr1jiMOnR3a5L6z74BgHQn
	 fbKMDLcdTOXvhr63vyK6I9gUf7u/QaVqGS7veH5wS1Xkg3jnMfFrUlqdkHMA7qQbrGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ED/rAaKVwPJEXm6eb/vDlWzfEbDm/7Ws0xspKtE2xRg=;
	b=yew24tqqjVW19tZMVDmgqA96nBzlZYVRKyCJA5FSXHnGRPYWpTwoHHnjZPBt1tR+flpK
	 drWH+y9n1OfbuiFS8qNkFJFCGnBYBOtKdB7pwpZEblM/JAUvbVWSEZpien7Mm+p5n1NJJ
	 98OAvoNxXsPy9jEOIE+xQUJPuo3VO+j5UUKjUehQ0MAXxXu0PEOEvs3gk+RSwYikeqUhe
	 Y9+PFKFZ2VSaCEmstIBQHSe5U3gxLAJ1NY5mOxbmFgKYUI3pGNNTSMGgh0ByO4SpwtEtf
	 jxX1JO7+v5lL4ksN0uc1wTBI7uwg8BUFD8W0PdG5+7wz4N/YSbqmHSCLaQJYQDNHhTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=ALdLVuxx;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5759C606A32D
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 11:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5759C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=ALdLVuxx
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4e8cea62795so274611f8f.0
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 03:49:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797594549; x=1798199349; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ED/rAaKVwPJEXm6eb/vDlWzfEbDm/7Ws0xspKtE2xRg=;
        b=ALdLVuxxtfox9M7VgFvr8L5dXOTkpH90dr7dMa3ZN38qEIlDcc3PYTgRt2jpEYbs5Y
         sfc5wFZEOWLGZihuNZ3yvjELErna757K+Eikd7BD/K5qy93y3Lw+tsF7UjOYldJq5Ydg
         Zugfx3PcXCX0Q1DBjuiSvPXnOJZoeVxLfMjRCx+3Ou6r20IYuLYtXlXN+/XavwcKW03X
         hVOren8OPyjhpVni8Jh7poki4gdKorI8FaCVDEdIqUt4tAomv0pH6oN4XQTKvsQFlBLO
         cSjkCKOoh/5mPd7zbvMb0LlKNYIttpvntfaZveqoiP3Itfi9HHxqXn8/EXdJzBBDCq3f
         L1dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594549; x=1798199349;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ED/rAaKVwPJEXm6eb/vDlWzfEbDm/7Ws0xspKtE2xRg=;
        b=k/rQRr3tMSNNir+V5PdaVdRvEQsokXlCJGZer/dIwQEIuMDx4bhPhURmNN9nZm5cSo
         vFuEZNVRAqi1yfZQI98dy8BPITg70QN+He1D5Flm0uT/f1+QrEQTZ73yLn2/i1cNURAx
         DqTsXbnlnfFwn5QBvdWbzfmCnuX/09ttzh6Tz7Yuf7fSzXRbnhAKPsclTDf1wNuURy/i
         N3I0gEdCv1GCXPb+ZyQXashhQRCksk+TJlS+nECEI6xQwDHr4pQ2FtxF1ITgmE61rwch
         HmJyXfJQZ4y+8BGRtXDV8M5myz421e8JW0QsbDBP814rkjPYiNwth15OyvH9WR+apmBr
         pTtg==
X-Forwarded-Encrypted: i=1; AL+hErEsupFMIDPdMoTc0rz4+ygj7WhWJTVds8zFOOtwu6LvxuFRyMwFNXTMOoC/t4dTpBmFqyk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+6cChTMrwk1GsbKj8fdAYsOzFOnSZUMryWNP2bUXVKZ2BhHBF
	e9iaM0btxs0CR1g2OsKO0bA5HY5qj5a3s/Dt87f1MrxG+In6/ESOgbbJ3U7si/Un2+k=
X-Gm-Gg: AZFdTZfvJTKejRYlnKQHu9A51T4eaIDPFsc+BfTjTZDls/lM1ccgqYgPoEv64ytXHjs
	I4HGdbcO45CJpjKKcPn5SSUl3IE0/OYpiFyfD14Re0518qUv2F4gZxh4NAngMgiLq+B0lL3bt4K
	s0xyCnNKsYNwn0IassrEOpFFw0J1Sg9k42OMl48l1l4Ji7KWkEpipMcR0nrelfOf7aa2cOJT9rP
	IbpGDI+SjYYZz3P0KNAGtLeABzSRCJqyuoEShIjsYob9GjvsrxV3mFtJfEtCW2w9+ZuCkdzanGj
	Y/j9iCcN2cvvtKph3atnyhC3CZP9558axdteF7HXWrZFGd2yMW5shFFLO0v5Doa7AAML2c6VEm/
	xQ6AqynTrv49MBk/YQC3XKTT2YtmQW4os+XsPaBhJWmzG0+Z/lXOVvrO1l5VZ6ZPNByHFTXv7Ee
	XMVUfNwtetlDB4c0UW6nhThYgyc5mC7w/dp0Z1KyudiDjjdrlTbEOno8WeupIEqSSemP3o/Pl2q
	DtMxunkGn4jjUXbIAO2RpCow1UnlQkMiS9K187cb+6KpOSrAwyUrTvnlZ0u/07/BVfRQpTZ+adl
	Nuuv8yj/CSk/t6ngWZ3NRTKu4IAJbms431hWN9g+8A==
X-Received: by 2002:a5d:6f1c:0:b0:4e1:7594:a89a with SMTP id ffacd0b85a97d-4eb81538202mr13623493f8f.2.1797594548601;
        Fri, 18 Dec 2026 03:49:08 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecc78fd833sm7019069f8f.28.2026.12.18.03.49.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:49:08 -0800 (PST)
Date: Fri, 18 Dec 2026 14:49:04 +0300
From: Dan Carpenter <dan@pereq.eu>
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org,
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH 1/5] KVM: arm64: vgic-its: Reset ->vgic_its_base on error
 path
Message-ID: <ayUdsCfAgaW64IKz@stanley.mountain>
References: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
 <20261218-vgic-setup-v1-1-b4fac7ab895f@pereq.eu>
 <sashiko-outbox-277446@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-277446@kernel.org>

On Fri, Dec 18, 2026 at 11:31:37AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] KVM: arm64: vgic-its: premature vgic_its_base set/reset races
>   with readers
> --

Yep.  Fair.  I'll re-write this using Sashiko's proposed fix.

regards,
dan carpenter

