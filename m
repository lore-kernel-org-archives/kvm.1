Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094387;
	b=juwO/UvxTpWDg6dfaPj5RWwU7Fm4UwmjQwBR/D8hbkKuKTROcyV4h4lJS0+YfDtzuAN0
	 R5Gl5swsqP52jplAG/pe1AbLadF1tDY6J7JmMU7EgVjpkPbVYf8QZIbh3M3PeeYY7MvWV
	 JdSxF0N8HeJ+l/B7A+rg7/a368ybTs0G29kxMTLvrdFDNOtzGaSMRn143DAihEIEQDbJm
	 xYl3OSPSxolUkgEsWkUYYqXLlvvDkvQdH68dcRO7iU3hvPPfRfessVLivegawBmEEmmXP
	 7L4+bl2XaGVbVDnhkvVBG4Rpm0fFMrdCx4nkd9eSCjBu6ZLARLIeUd4Be3qRZ+o12hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094387;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=zexCX5pmHrXBZEW3psBk53ZFDvvdBsztBbdjvB7xAUY=;
	b=QMfCelP3PZ9BdQcBy010tN7W9MV4+Ov1B4vaSV7L3ooRBeegj1d88Ngm2dshydk6mlgq
	 LFQCUTCGakMXBX70OSL26OyM/GyDFR46d4Q2fC8paDYt8mgOe63EXphZXko5zpoS0ztSh
	 ZZgm0sAqYAFsS9qo484GFfhS78B2DN8F2EJf0CNT3VPTFuxkIKWk6jYY5g5vwOn95YEIo
	 UcHDudO1rDAqfm8xmHjDS4aL3+snvg8Luvwaj6BfrJyR+RhsvdvAiJJAZ+BeaWuPpDoS1
	 2VubRO/H+QThgYLhi3pAxiFaO+f5/k1Drx7l1F5jKzIzFBTuYbwMh9qmTJz6tWF19yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B3A606A31A;
	Tue,  1 Dec 2026 03:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B3A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 0C99040E0219;
	Tue,  1 Dec 2026 03:06:25 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id tK8HUET-Xnbe; Tue,  1 Dec 2026 03:06:22 +0000 (UTC)
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 3ADCC40E0140;
	Tue,  1 Dec 2026 03:05:57 +0000 (UTC)
Date: Mon, 30 Nov 2026 19:05:53 -0800
From: Borislav Petkov <bp@alien8.de>
To: Jason Gunthorpe <jgg@nvidia.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Michael Roth <michael.roth@amd.com>
Cc: Alexey Kardashevskiy <aik@amd.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Kiryl Shutsemau <kas@kernel.org>,
	kvm@vger.kernel.org, linux-coco@lists.linux.dev,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	Lukas Wunner <lukas@wunner.de>, Ingo Molnar <mingo@redhat.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org,
	Jiri Pirko <jiri@resnulli.us>, patches@lists.linux.dev,
	Yeoreum Yun <yeoreum.yun@arm.com>
Subject: Re: [PATCH tsm 4/4] attestation: Move AMD SEV Guest tsm_report driver
Message-ID: <20261201030553.GIaw45kbbzhKzVJ1gr@fat_crate.local>
References: <0-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <4-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>

On Mon, Nov 30, 2026 at 08:52:24PM -0400, Jason Gunthorpe wrote:
> sev-guest.c is the driver for the Root of Trust inside the PSP accessed
> by confidential VMs.

"The driver provides userspace interface to communicate with the PSP to
request the attestation report and more."

So "and more" is no more?

Nothing else is going to need this thing and it will get hijacked into
attestation/?

I guess that's a question for Tom and Mike...

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
