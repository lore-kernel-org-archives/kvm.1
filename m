Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344444;
	b=sfOyMbeMNDcZcfaUH8W3RVO3+feG6sIJylWd3xLQciai/kQwmc/CmC6YI8+QQ+mBFAWQ
	 O7NZiUsoCBPOGaQj7gOMHtQYYV6gbU66+nJONSyxQp4RTCciIM5mSoNretGd9GmE/nQ6b
	 Rycbl0kf4IVa/ylU36xt88Pcmf5yObgKjQz1CSB7JRsB49Ja2St/r+1e6HYjINGL3s21T
	 mBsQp/M/nc5WQK20IAafWhps3n1kTL2YJc4wTfyniAb4b7n04ziFpPyLFURz5w+HP7ufx
	 uqyK+2XDYzhptePNdxFcAMy2y7FkLhNIn1ECLvICyzlSpfe7QP1e+lyzmamY8JXR60A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=JW6Hnr3h+bi0vkwRUGYsTb/eXOrKpwRZpU7ZrsfOrNQ=;
	b=qez3822M9Kp3lXNMkiSYHuckQjHFqVcpokyMBSy+HO7nKH98k97/z62GKOMjlS0LlIGY
	 gLt1WOXgsUv5HejlUlX03SLG5LKZCSHPZf+vzjsKcHpk+KPupDjUya1qNLxemrCJ6DngK
	 tnCtb9kegUUq/w+OhwcIFvTX1IkxtvylYiaOiCZhFjWDg/AtygK5w+GV/eGei5C0YzyxR
	 0w5snY//u8xRhTGkGl/PqXZ7GsA3zqbmiaZ/SUoPOMGPSCxmHCelxDWDxQJWILC1dWDBL
	 ZbjRD+ZQqg41CojWujajANTI7akQduGO8G0NtjU7wr6wZrN/uuhM69k7eRKOKF7k3Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=YCFg5pQT;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7CA9606A321
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 14:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7CA9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=YCFg5pQT
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so8542895e9.1
        for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 06:20:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797344442; x=1797949242; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JW6Hnr3h+bi0vkwRUGYsTb/eXOrKpwRZpU7ZrsfOrNQ=;
        b=YCFg5pQTELtclZxYILJTWg9eCUzR+mCMbNjMAyzVpHO48tCbtWLLkx+Ljx619ewfpd
         pmKjJxfidimJLiUjUVkPlMAE/2CohLcjPP6fi6xLYc2h/OO552nEIujM6LzlgqFvifDP
         1g/xrsPi30kFAj+OlLGqQLfiqn3RkgY8G8HvVzGZGrvGuigc+np+h1Z0xw9r0MqfzoXl
         1yRqB2XCwSlTPvzkY06K4cnR1BN4FAF2mR5WtIMSQAluPQwD1X0qteqh3VNshTrOHu9L
         urlPCqn0ukuU+MfBs7AQV5teUSgveH/xbImJcVz2tuLjkjIPYosw6pp6W3KfcFmaEK/Q
         jFxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344442; x=1797949242;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JW6Hnr3h+bi0vkwRUGYsTb/eXOrKpwRZpU7ZrsfOrNQ=;
        b=lYPdREoqLehGyAgKCcIsnphTjSbCsUPcs4kC+zLNjlv5NUnSKD9U+R79ggCN8RFaP8
         YsndGkwOgQ6k8aXPrvaQow0dEx4T9gtIsbunJc4p53Nje0cbxU3pEEc7cAfr68+2e7Ay
         aQ808EATPS2xt6ik/qB+U3/Te9EcLonp3NBKk+qMucJ3xmzRM5f1vEcvfi7z8OwYkWh8
         oyZ30BMQCRM6v53J+7ZYhKFqxinNHGnioDPfEKTgq+2m9XpSyyVFpnqosuL1qhZGb6bN
         XvHEnwNlowvLi2w/HB+ArIIZJUDm+9MSNaV5ChPCG7USKcz23HrTpD5uFJjfy2gPCXyA
         1+6g==
X-Forwarded-Encrypted: i=1; AL+hErFiQ967RYaVJEAtDeE8D5fEUlC3SHjsIbPucFfuQ2PuMzfcyNBHwB8pHlrLrW3eMSnxPx0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ4xRWCV2rWhUm+sBwNaVesAInV9e7ox2CYsbAji8H5ghTWo1z
	oVoLovKgZ33TWkB2Gz5tqwmEQuW9uy2gHoiMmx7DragBl1XuqfuOGLvDOPB+ZNYc/lE=
X-Gm-Gg: AZFdTZeh7BoLTbhGxHWNXN0cYNgAvLvEoJVasgdsq7aXWDh/bq20lS4m/7FC0ewAyej
	1CCEUfrY9hvCCydCgbJXGfZ0QVUC6K7wwtcur5zlHDqGIcR9JKAxvJMlocvezxorI0X27qhWP07
	cphE3ZENM4bHeTOzqbWUs5MyrdGYu682HLZqiv5UwpewRP7u3hCsON7L7LSxSobDqOYKva7cxPT
	O1hpJAtnf+C8ruBEgo+lAlMdGla/VZlr5nr+27RxScthLG4U+GrOGLEHo6jKNG1/eDplV4dxOTB
	KfidugaLMFTY/oHJrJnuugs5FH8lairdRFtbe3R+pX8ADuQjUvLUrc2G+rTTH2ljwPHrChS7Iim
	a1ZqTsnPnyrQSZulZPgtWDZPbhSc6sOrGHEos8siuKYyBURYSBNHWOtRsYxPwa0TyobIe7cOiKB
	VCRFRIFFusGnJ3DXvVr6HfFNoD8CuStJ2YulOmgf2pVCD7DBnHmTJ5VZHvdlO8oYum5noaT+DUW
	m7i0if5TuYzQR7WVZrZurIChEgF5WD9TTd927SZpompmek1QnxZT9YsQAumq9AEV8JxsZOKTUZ2
	qlNYW2QLbbBf7A4+4rkpRfGXGiGYzROIvrVxleo4Ng==
X-Received: by 2002:a05:600c:1987:b0:4bd:8377:c249 with SMTP id 5b1f17b1804b1-4bd8377c3c6mr117859265e9.3.1797344441851;
        Tue, 15 Dec 2026 06:20:41 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaf37sm56818155e9.11.2026.12.15.06.20.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:20:41 -0800 (PST)
Date: Tue, 15 Dec 2026 17:20:37 +0300
From: Dan Carpenter <dan@pereq.eu>
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org,
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH 1/2] KVM: arm64: nv: Make a shadow stage-2 fault retry
 after a stage-2 TLBI
Message-ID: <ayFMtRG7m8iAv48T@stanley.mountain>
References: <20261215-s2-fill-race_send_v2-v1-0-0f8d4bef3e4d@pereq.eu>
 <20261215-s2-fill-race_send_v2-v1-1-0f8d4bef3e4d@pereq.eu>
 <sashiko-outbox-270569@kernel.org>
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
In-Reply-To: <sashiko-outbox-270569@kernel.org>

A lot of good points.  I'm not going to fix issue about the global
mmu_invalidate_seq counter, but the rest is valid...

regards,
dan carpenter

