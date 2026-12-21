Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883317;
	b=uVEIaVpjVGSj/hF3ygTt1C0115OMlD4hCqDVAOhmtzQ+mh3EWBx2SBrB30aSsxT5tzd8
	 yrG3x/CWAbB6PgPq7I3MTZZEhQ60fnoCYoPRRcV5Pp6qHyblQHa1R3EZKOgJvk2FOtofZ
	 cpHAzrFcW+iZi6fxX4I7NGN+JjY2RAkpMi/m/OWc+BQqeGeHTNgzh3H/uk9dr66huYnkc
	 95sxo082WmmVNy44kb2AfIKpAOOZ/G/MwQbrO53GAQ8xICmDhpgt/i6F74dTfIur6hpoS
	 j6c1PO6f07CvbSKEZZrJNxigHRMnl+J/7DntVtZag6TCeXOMjHr5sQ1fOnN2HC9fXYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=udg/01RnwSDlTZE+sa0qaTvZVjTyG2cJKqhQ8EMRYgk=;
	b=FHbpZYwBkqhvcrZO6gXOOclL52GcNP3ACNHPLC/yY8QTVXFqLlMCYDkvwG29sw3jS5Ur
	 UCIE7vcJtLEmAvvnP+qysf+nkgDSWegtQaQ/vU0Dn58CRxC40Tutmg5oHc1hNONgjVhem
	 yHlpuSxutbKzdMx+kVPJKhXGHHhimojMmWgi2qmGG5xuYU22d5DCE2V850j28OkmE7OTz
	 Mi6EGQk0HZdCyyvC4bktjKlYbyHgpl8XxCrhF4aK8LRgduujtitWOjeAXpGGEC+TaC00O
	 wE3dXTC0c+vhdvf39R8Apy2VslU3QTSpnayMYEm+fNEbPGaPq/1VevxekOeHKHNw1Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=gJtfVPfl;
	arc=none smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18CA606A330
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 20:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E18CA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=gJtfVPfl
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-681fb6eadedso138391d50.2
        for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 12:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797883316; x=1798488116; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=udg/01RnwSDlTZE+sa0qaTvZVjTyG2cJKqhQ8EMRYgk=;
        b=gJtfVPflzsxzv6hGoaneeS86+zAmAoVIyXExKP69qNM7Dm5pPhW+vXATpG0lB15xco
         MWA8hqhtHx12vlTLoqpBUDeBSnGBvdzYAyTf5mF8iEWNoO4N79GcC2/7+bbTLG6Ygk+D
         VXyHdHxMmcRTAXDsbH3/qeu3LMG7IyoXpnuVzVsRWsitkowsvnScko3dRwBiTCzy8v/6
         xfBh8J2oGxGTLfqAnXK1Dio8KQzH/FYLp8c6lpgeB1Qa9WdIuT1RJYHiRBDjyoWfWzLW
         A47d2+PoJ0VQK22w8x5EHNtavEl17U3DxU1L0YPnsIqmTB6iGvRtDOP8BxGiRu6jMUPn
         HbRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883316; x=1798488116;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=udg/01RnwSDlTZE+sa0qaTvZVjTyG2cJKqhQ8EMRYgk=;
        b=HtbxKrk6C76OxP8bcQmSr5LVRYUupDnij+EdBnUcFSibEtEW/E+YW/N5sYksDFrswN
         8/VfOXEY/pork4BrO4eBDRdWvcMJ1SlzIjc1tuIpdEharlOAI+kXjwlBBLOea2GkiDpj
         pOb884DDf0RaC0Ie2nqk+13hrmUV0/Y7juhQDZl1I0dg0s8cow8SlYubm6ViiYnY4zmg
         HK6MeuIGqtPD3zqT1DaEYiw5vccsuufbxxcuuWiAksUHNpuIFAdQVa7OgObWLmuPIV5w
         ruj0Gu3Mf/nMLmP12GLLxZc0GqxDEhP5jvpiPvFpqpPe6HqT3TvHJxzqt1jTUR8qENcE
         QyKg==
X-Forwarded-Encrypted: i=1; AL+hErHlMTk49UJ+9b8EQiymAgAKJIGOyMkMA5hcRoP5kPJNoZjK15PXDqaqqQuHOYNashipeI4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIIlqSXLJ5257Ib1Zd8/k7YNYzMBgcgcDO0P9XK0r5KSEVFhBW
	xAXcs5QvjthUaLCfse7FDEePE0VbmqMbClOYKvwsrN1ikMjI2J/QxsFcjZAtt4UlKZY=
X-Gm-Gg: AZFdTZcWvuuJapRTbuHMC6QF8F5hZBNwap/H6W+ZO70TudvPktkiu16pq92wbdzZx9b
	CMsoPLfbU19pmUm1mSa7M9eMzQIveUBwC9FLshqcg6r+L+jxAjShJnESYuS7pH35Yr1kD0eaT3t
	+qf2YPAzIHRpMYvcn6UK86zAxS3085AytPoJCBNHin9ZO/o3G5S6Kz6F+eTB3kHnfzdiJ2bM6Ct
	g1TsbpxuCoCp0+TFZ7aCGhazFCsw6dUtXrS6ZPN7ci2Cbkkuz/bdPPQQu/QANLbZQByAEqU5YO3
	0k4HC6FmUjerLESVM5GHVWqTsg6DHg1eb5GKTL+DVQBGsFZ4agY1i2hvfY6Xpfaj9GsinGOj2+e
	7wa/2keQcjaSnnSQlq/kplpKKcOrrD9bTHUzk0yKgLVWiuruhlnYv/LzvhVabv23TlR18hO9gtO
	KgnTOCLtvxf5UlflM+reNUFzIiluTDavFxwJNCLE3vBoOk6YP9GN8747KdDgzOnnzqMv+wCuR1E
	njl5odLE41d7xtEJEhWqoBr6vfC5qXmLEOB8Tw6QDSGtfrVYW4El6NbeWByFCe2e9vjOM27AdWI
	yg5kDnt1gW1+RrPWrm8vZNqnEQfoxzYfI458C/WV0S1ufuGtbYkB7W5yT0sPNpeBTcWm4WbTXd0
	sHkva+c9/ebnqmKkvPKtnZeYI0veUFFQ=
X-Received: by 2002:a05:690e:1386:b0:681:dc3c:2f24 with SMTP id 956f58d0204a3-681dc3c332cmr2826660d50.45.1797883315826;
        Mon, 21 Dec 2026 12:01:55 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68193fsm70373201cf.24.2026.12.21.12.01.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:01:54 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xfjZx-00000001OsM-3mJi;
	Mon, 21 Dec 2026 16:01:53 -0400
Date: Mon, 21 Dec 2026 16:01:53 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: x86@kernel.org, linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-crypto@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Lukas Wunner <lukas@wunner.de>, Jiri Pirko <jiri@resnulli.us>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Ashish Kalra <ashish.kalra@amd.com>,
	"Steven Rostedt (VMware)" <rostedt@goodmis.org>,
	Jonathan Corbet <corbet@lwn.net>, Jakub Kicinski <kuba@kernel.org>,
	Vincent Donnefort <vdonnefort@google.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Tycho Andersen (AMD)" <tycho@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Michael Roth <michael.roth@amd.com>,
	Liam Merwick <liam.merwick@oracle.com>,
	Pavan Kumar Paluri <papaluri@amd.com>,
	Joerg Roedel <jroedel@suse.de>,
	"Pratik R. Sampat" <prsampat@amd.com>, linux-coco@lists.linux.dev,
	Santosh Shukla <santosh.shukla@amd.com>,
	Scott Soule Cheloha <scott.cheloha@amd.com>,
	Ackerley Tng <ackerleytng@google.com>,
	Fuad Tabba <tabba@google.com>, Xu Yilun <yilun.xu@linux.intel.com>,
	aik@ozlabs.ru
Subject: Re: [PATCH kernel 4/4] crypto/ccp/tio: Move the SEV-TIO host TSM to
 drivers/attestation/amd/host as a module
Message-ID: <20261221200153.GH134039@ziepe.ca>
References: <20261211103813.3880585-1-aik@amd.com>
 <20261211103813.3880585-5-aik@amd.com>
 <20261211203031.GJ2497031@ziepe.ca>
 <73832d0f-7da9-4135-960c-4a123ab134af@amd.com>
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
In-Reply-To: <73832d0f-7da9-4135-960c-4a123ab134af@amd.com>

On Mon, Dec 14, 2026 at 08:00:52PM +1100, Alexey Kardashevskiy wrote:
> On 12/12/26 07:30, Jason Gunthorpe wrote:
> > On Fri, Dec 11, 2026 at 09:38:13PM +1100, Alexey Kardashevskiy wrote:
> > > Move the SEV-TIO host TSM sources (sev-dev-tio.c, sev-dev-tsm.c and their
> > > headers) out of crypto/ccp to drivers/attestation/amd/host/ and build them
> > > as a separate module, sev-tio-host, instead of linking the objects into
> > > ccp. ccp does not know about the TSM anymore.
> > > 
> > > The module calls what ccp exports: sev_do_cmd(), snp_alloc_firmware_page(),
> > > snp_free_firmware_page() and sev_get_device() which is exported now.
> > > SEV-TIO commands start with the length of the command buffer, ccp uses it
> > > so it does not have to know the structure of every command.
> > > 
> > > sev_tio_host_init() and sev_tio_host_uninit() are exported by the module,
> > > KVM calls them as before. The module also tries to create the TSM device
> > > when it is loaded, and destroys it when it is unloaded. The state of the
> > > host TSM is the driver data of the TSM device, the module finds it there,
> > > it does not keep it in a global.
> > 
> > The module init/exit functions seem really weird, can this exist
> > independently of KVM or not? If we have to wait for kvm then kvm
> > should be the only one to init. If we don't then kvm shouldn't be
> > involved..
> 
> The module init/exit for the built-in KVM (which is allowed),
> otherwise not needed. I moved the setup calls to KVM to make the
> cross module calls simpler (like that now dropped
> __sev_do_cmd_locked).

You can't have built in kvm calling a function in a module, so this is
impossible.

> In general we do not init SNP in the PSP until KVM asks for it, and
> TIO is initialized by the same SNP_INIT_EX call. Which would not be
> really needed if we wanted baremetal IDE without SNP but this is
> what it is now.

So what happens if I want to do SPDM but I don't start KVM? I think
that's going to be the expected flow from the initrd?

It sounds backwards to me, you should have the shared cross-functional
SNP parts in their own stuff and TSM can init SNP, or KVM depending on
need.

Jason
