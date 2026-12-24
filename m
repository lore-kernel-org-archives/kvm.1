Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798090654;
	b=N0vkQzgxLVzRRkHf9Z9ElJm2dy8JPsMaavr5pNMp/o24yHCEfRtDusmb3wUFWSYDVyxO
	 NnxwQK5T/05I7UoDPw8PAZk5Muv22FfEJCXMCBxaR99Cd8GPcwRem1b3+58W3L+kK7B7f
	 GSRk1bAQkl+utF/PboYVgWqkGJGuDkUoWeaQuuOZxnjCk05KtRLLN9/dVLKTKNRm0CSn7
	 kvAGDPtCjB4FRW5LHEiWxgfe3Gcx2tXtnsJZsRNec195OMTME2mcB3PCXV2RBD8D9/d+G
	 d+kBtFwfQADPJD+nYFmAys7k/zB3dVA5y2961rkToo8CAQx6MAvZDOaLgWKbjWNnRnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798090654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=A544WCjC2JvzLnYpJ2jISOWJfXubMjF27+oVtkmH3kg=;
	b=cry00KRSvOgRZWCsCIrAsaEsGQvz8wW7uzZBgIJRzTw1Ocn19SXvyU/bnTy3OYnuE2tP
	 V4jFTLcRGSwDKeZoksw3daZdVBcOtjcQh0qaIMNDXy/oTFRg6EC3DqkO4uKYns+Hlv+hg
	 iACPL2afe4XpEX/X6PqrAheQgZrDpeGVNhJNNd0dAItcyYOEudf5iTmqw5Gd5yW41WiCp
	 jqbjZYUv83MFkOz1LhSogpOTeCSXHg2o7DxQjyaQG33tKUmL+SvpvFZbOX8Pf/62iP2rF
	 hr4M0M7Wsfb/EqGr0xX7nOTT794ldhokraERstGEby9N34CNP+oVpmZ4NmlqQdI7vag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=NfluIpJ2;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE968606A333
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 05:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE968606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=NfluIpJ2
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so22166065e9.2
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 21:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798090652; x=1798695452; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A544WCjC2JvzLnYpJ2jISOWJfXubMjF27+oVtkmH3kg=;
        b=NfluIpJ2qN6ZI+gkmzW0QLVJk2t4evfVGrp1C8YJSuUE/fV74BBxSdMuajmzqsFLVt
         jZeXRrjracf9jw5roUO9qzR6MDtMfv9N3Z6upqZPPXg5+0puzsxiEOXZfp/h4UBvKpx1
         F24OGTJBsWPnOkCrFme7IzCNBkk1JJPZJS5AOuDnAXNZdhohZtf7DnMyO1NHaZDDNph6
         56PPsqLrQa9MNLKyV3914bAtU48T/tTTvidyyP4wXOM7xMNKIOJZjxvt1WPiWq/nILu7
         yDG0/I+TrbzECU32sXw+0bKQCpc+aYlcemtvlhGaD1fe3AHiaephkoPcqMoXpLKlgvIv
         wnuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798090652; x=1798695452;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A544WCjC2JvzLnYpJ2jISOWJfXubMjF27+oVtkmH3kg=;
        b=GTJS56nsleMIcvn8Pkvcd4FOvmJvO/9FKbfKv7iz4++X3Oy3vLR6W+8R8+w6CyY+mF
         9X3DPMscIYugrD6j2o3G2F6Rs1Da1AYsPL57lOuqTOfWgCu84iZ6WLF5eUn5gUpXGKMK
         yJ2R+WdIQHFLeaUStOe3bZKJmb0OWbCv7rw2DaOe5ydhmOkbDzn01CXJ8Tr+vnXGOR39
         l4Z/pROd0l84jClflQxhE1XP2VOe4VQD1YlnhvPr+AJMxKkrUOeDJP98EFZYvT/AJ4R7
         wkri13gXOuw5rnq2Ma+POvfpNnf+wwzwqnq7sZqtTgc537a6vejyc4bila1AX8RoqvMf
         7fXg==
X-Forwarded-Encrypted: i=1; AL+hErFAesy9ufZ73EimmA+Dobz1pBKfHELUnkKP7hspYZxU4THR13XDlfl0HJB+aoO1zaP1vrE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFn7EEFMENE+AGRYO/DbJdwMMV3gVVm5xiVXeLFo3Bq5XObG1h3
	1UspH+Ial1MYA5DG3lStF35+DOXTrA9duBpJm2HWt+lPn/2pajti6pibL0TEq9x8fL4=
X-Gm-Gg: AZFdTZd2ETP0eZ1/xLumJJ68Aq0asiytog/8ROLLnIMTAifQ0LtOyQisLev7foD1IKo
	0zGFAFsPib2UpAz87YdIOKqHrqbT+yHfSztyAcXOaJfqK4KUxj1SxJ3dhkuCcYkpTsGrs/jo9Dz
	NCBsnCHGhWTGVxE2X7xHTKSqcTR8m/y6bAJbCpKpgjWlmnR1z7eoLvQlp1CafiqfaRPPvjEu0U0
	RtPjF/DcX9fOSoFD61mAlJCEhy8WkxbaCPkDHRp3j1bI/AXIOoHIaqcpt3h8leEbtNtq0TDK2Gy
	I9pQtTCAQChrhBgVqbHdojqeit9HHav4/yW6yp45nOnUA3nKqFzChfaQoXQPjdBiJaa3hfSDvL4
	EYfgck80nRSbwYemF64irrO/K2rCLQyMgapqSDapdxw7DHqlnM69Na2IiEsZ/Eb5ycy+5VChAmU
	XGVrELFeYLhjk3MyQA7BjZ9tAqv3Zh1JKI3Fs+Q66eDaKTljGGyE+5S7NagQJHgpEYPkPWojoO2
	5EzALLiWnGuK+C5xnR/iWPZ9k4PvEI4eW/N5aTy2+hxrqfNnDnXooNmyOW6VcgoY7l0S7ljZ6q6
	KiHFogjSIEdlsUB3B9VsWmZ3hs/QdcvA0vuJMbO/
X-Received: by 2002:a05:600d:650f:20b0:4bd:972f:d351 with SMTP id 5b1f17b1804b1-4bdcf891513mr87729785e9.7.1798090651206;
        Wed, 23 Dec 2026 21:37:31 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm374397735e9.4.2026.12.23.21.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:37:30 -0800 (PST)
Date: Thu, 24 Dec 2026 08:37:27 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Oliver Upton <oupton@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Eric Auger <eric.auger@redhat.com>,
	Andre Przywara <andre.przywara@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	kvm@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 0/5] KVM: arm64: vgic: Fix some minor vgic initialization
 bugs
Message-ID: <ayyvl59iZePA1A_I@stanley.mountain>
References: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
 <aywpGSfJYpr282mA@kernel.org>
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
In-Reply-To: <aywpGSfJYpr282mA@kernel.org>

On Wed, Dec 23, 2026 at 12:03:37PM -0800, Oliver Upton wrote:
> On Fri, Dec 18, 2026 at 02:21:02PM +0300, Dan Carpenter wrote:
> > These are minor bugs that affect vgic initialization.  They come
> > from our formal analysis at Pereq.  I don't think any of them have any
> > effect on real life, but they're hopefully easy to review.
> 
> Besides the sashiko bug and my changelog nitpick this all looks good to
> me, care to respin?
> 

Yep, I'll respin.  But I'm out of office until Jan 11.

regards,
dan carpenter

