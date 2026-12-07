Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658438;
	b=5Zk/ckXHPvgghr0cNUFKvHWrwjR2R64WJkSA2hd0EBflRpjS9QC0NIqYaz8h3cuuwuHs
	 eQSyYI7Ez/oKeckHgE+05RUM18A64ZZBj3Lg1Z+8c3r9DkmUvPcP7NvDy+hL1VO9TfQi/
	 4oBCAcK7oNPvCzTI7pq8OyGbEAgqT9VZw5MX8zaXk0W08D1K0PwsrEV7U4+K1rc0VsQ4m
	 yogIDi5iSJYrllX5DOCrs8eOgjXIKeRc0R7hojtNFLNf6zalnDHbQFJ8DnMRvaIR5hI9l
	 zMkC+bFlFUkrNDt11pI8mNo0bZZ6wihgHe1ZrP83+jW8NOGFCjc5ROxDKc5ZEP3tmDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=tkzb6jhc054yOb4dtExpC/bZKQ4z6FFDWFFHSAg3h0s=;
	b=KBHU75nPeakZCVCEwH4lwaZ04sOjEsK3djNa6qPBF2rkR/wqe9/03zsIoSfXjmDpZJn/
	 YjjamD99ydnPQbkNi6UMnXHGINv4a8DB4dJy+PPkpitRS/U2uwzFTQBQ+45cqAYnutuQw
	 K+9zTwQXzXqFdZNztwZ8kxssjxDpmjlgU7hmpuQRvFuH1TOlY/WhdNkBkJPHgpjy5w5is
	 dbIC/KQB6F98hOgewTwdwvb+lfYYc3EbKD6U0/7Z4+IywrNOi5oRJb3GiVUEnptyTS5vi
	 BY7Bi3zBD5voULVvYbylqyu7+iah2D3LaOsTdDkjtJhFjEd6jamneJ6FhLiieTBlUYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=rEVmE4pQ;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6537C606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 15:47:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6537C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=rEVmE4pQ
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so35229725e9.3
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 07:47:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796658435; x=1797263235; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tkzb6jhc054yOb4dtExpC/bZKQ4z6FFDWFFHSAg3h0s=;
        b=rEVmE4pQjTyjwO0PX869eS5X6sQMvKWJLuGtQ6uOsLpuzUn/hptwoSaGaCT+TNdn3G
         e2FIfLV5/bzrjq90lKpEq3sAaLVXI+JVYW4E+RFPsj+pEX/UoKNIEbBpIJDJuokPm+D4
         MM81C+80SqJbRBP850x2yaFL9eiDwfT4+oY4ov9E0JuaWu4hgf5dMIagZtuDaUIvgIvZ
         5b9mCJy1pJhmmYuZ9feFhrhiuFN19YvxRGXmebrrb2axTlLplZ2sUxrXeFvvGoWH7Z3Z
         kNJrvQ7Mh+544F+1E0+j5fkbczkXZRgjcLO6L5dYC0bO5rEADBO6xzmrmxTApex9HbiC
         q5vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658435; x=1797263235;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tkzb6jhc054yOb4dtExpC/bZKQ4z6FFDWFFHSAg3h0s=;
        b=sGv/h0+7XFukF9zBqiW4+DFoyCY68plBtJAzGdOqjChsiOfR101Ylp2Dhjfs75VLCG
         L4ggRyB8U4PRL49Gk2xlcTuLv1v64FyfPsvWGPyDL2oRjZysuLVCPBbWNfnQKla7N31l
         udYsOrD2opg6dIP7/Nh5EqzQg1owcdc8T9ov+Xq0WWT3XZfgWwNe3Mrvqywopbh0I0BW
         Ozvui8EMazgrwntOHhh+OcmwDaBL1QTFQf4jGwXrKAPwBL4d6oGWZVgiEidn/4V01zfJ
         TSX79HC2meE0zxfYqRPDMs83R6aq+4qzr2XdYA9W4ICcg8wOs2jKNFuTzqIOgyXy/nv5
         vwAw==
X-Forwarded-Encrypted: i=1; AL+hErGXaY9odjn1iyPiYKf9s8NU12q6VvcMmkXrzD/ReRE0blqOxo3kwFa6nprl24cBKx0G+d0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8uuf37Lqu20E/aDBM1WzlcBPMIMIpgDpldziq3LL0qBUL4OS13
	gn2IVyH7pkz84e0LCZGuGHgUCOwSCueeEEqmv+Xus5M7EV0zUwDYrCHQn8lNZrcLlKc=
X-Gm-Gg: AZFdTZcZ1vZrkQ5BvvEMcj3Y41QTDdJVnJa52YAanBD90/2FLwDiLffOURUI8MmtmYZ
	vAU4Pz/OP25rzAVpzFnJKCs/RnRnwiWK/xKOdKUEuUAKrUUsCJnnelqnKtvMDlAQN1IsdnlegiG
	qmDEwaLrmbN7gzlpKqJHvJrAt5ShfJLKvaIPsOgIKL2PeaFrKY4sJkvy8BvOLDz3RoIhXX9OPaJ
	L4hhHoICnCQiftdGTMXjYjh39oJWdVl5alP/siSzIjd+baMmmdGd9tO3rjmvWfZlickbIYU591B
	COf9d/C20MEzdfo+5dNWD1X47+KVN5Ar2Zq8tZmn9Cm4UO3YdsYaVLMbtBkgoXIXSufl/XhbBGR
	U3fX5iouVWIp9XS9ImgIlMjnbtbRMwTCReEX4/jbYh5emfnAd2o4vCs+Xu30YHInD6B2kdyzcRa
	y5+/dAz3WWydkk7t5BVQDKiw9LH18IADliS/jEjsFDyX/tY0v93TbD3pplEN+IerLlGEhJhDPaJ
	NvitejJk1F9kulkztlhtWfe3EyDpD3Xe1vsIzBp+9PS/D7X9+7Lv/QTkue8wu6fDQ+xGSWd3FgD
	f856HZmOMfHSnkFSNSvDlI5nSVqO+8VIrMMs
X-Received: by 2002:a05:600c:3544:b0:4a2:1050:aff with SMTP id 5b1f17b1804b1-4bbeb8bf40bmr222652735e9.6.1796658435586;
        Mon, 07 Dec 2026 07:47:15 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17c68f0sm141516405e9.3.2026.12.07.07.47.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:47:15 -0800 (PST)
Date: Mon, 7 Dec 2026 16:47:10 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Peter Fang <peter.fang@intel.com>, linux-coco@lists.linux.dev, 
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, 
	linux-doc@vger.kernel.org, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, jarkko@kernel.org, zohar@linux.ibm.com, yeoreum.yun@arm.com, 
	aneesh.kumar@kernel.org, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 1/9] attestation: Add the base family
 specification and generated files
Message-ID: <axbOhaGYLd6J3q6o@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-2-jiri@resnulli.us>
 <179573913907.519186.8407997114208887089.b4-review@b4>
 <awl4L8vEV5bvwE-Z@FV6GYCPJ69>
 <20261130202539.GA114472@nvidia.com>
 <axAf-XzKgcyP1Fmb@FV6GYCPJ69>
 <axKOsolwxcVp0oxE@FV6GYCPJ69>
 <axL5AoaIN8KYeaT8@intel.com>
 <axa5KNdTgiGop9RV@FV6GYCPJ69>
 <20261207135522.GA4186851@nvidia.com>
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
In-Reply-To: <20261207135522.GA4186851@nvidia.com>

Mon, Dec 07, 2026 at 02:55:22PM +0100, jgg@nvidia.com wrote:
>On Mon, Dec 07, 2026 at 02:49:22PM +0100, Jiri Pirko wrote:
>> Fri, Dec 04, 2026 at 06:31:46PM +0100, peter.fang@intel.com wrote:
>> >On Fri, Dec 04, 2026 at 11:00:51AM +0100, Jiri Pirko wrote:
>> >> Wed, Dec 02, 2026 at 03:01:58PM +0100, jiri@resnulli.us wrote:
>> >> >Mon, Nov 30, 2026 at 09:25:39PM +0100, jgg@nvidia.com wrote:
>> >> >>On Fri, Nov 27, 2026 at 01:54:49PM +0100, Jiri Pirko wrote:
>> >> 
>> >> [..]
>> >> 
>> >> >>> >The comment should be improved to define what consitutes a 'format'. I
>> >> >>> >was advocating that the format should define enough to check the
>> >> >>> >signature and the challenge universally.
>> >> >>> >
>> >> >>> >Like Peter described the new TDX evidence as "tdx-quote-eat-cwt-1.0".
>> >> >>> >
>> >> >>> >Poking at the IETF RFCs with AI a bit I think it should be described
>> >> >>> >as "CWT EAT" in this language. The EAT RFC defines the location of the
>> >> >>> >challenge and uses the CWT packaging which defines how the signature
>> >> >>> >is placed.
>> >> >>> >
>> >> >>> >I think ARM uses this format too, IDK what AMD uses.
>> >> >>> >
>> >> >>> >The EAT itself should have information inside that describes the
>> >> >>> >"tdx-quote-1.0" idea, so we don't need it externally.
>> >> >>> 
>> >> >>> Perhaps we need 2 attributes, "evidence-packaging" and
>> >> >>> "evidence-format"? This is a bit unclear to me to be honest.
>> >> >>
>> >> >>I think for now we can just have the packaging, the "CWT EAT". It is
>> >> >>supposed to be self describing so userspace should be able to
>> >> >>understand what it is after looking inside it.
>> >> >
>> >> >Okay.
>> >> 
>> >> Actually, how do you know that quote-dice is "CWT EAT"? I wasn't able to
>> >> find this anywhere. Could someone from Intel jump in and point me to
>> >> where this is claimed? Peter?
>> >
>> >Hi Jiri,
>> >
>> >The public documentation is not out yet. Intel should publish something
>> >in the near future. The DICE-based quotes will be in the CWT EAT format,
>> >but I think the exact details are still in the works.
>> 
>> Okay, thanks for confirmation. I will make this a generic cwt-eat format
>> then.
>
>But just to be really clear, use of the cwt-eat format would require
>that the eat be self-describing, ideally in a consistent way.
>
>IIRC there is a standard locator in the EAT that you should be using.
>
>I'd really be happy to see drivers come with dumps of what are in
>their tokens before we allow them to use these generic
>interfaces. Just so we know it is being done properly. Maybe that is
>too much of a dream..

Okay, I'm starting to be a bit clueless about how exactly to lay this
out. I used AI to decode the CCA and TDX DICE samples. Here are the
layouts at the same level of detail:

Arm CCA, delegated mode [1][2]:

    CBOR tag 907: CCA evidence collection
      map key 44234: Platform evidence
        [263, byte string containing CBOR]
          CBOR tag 18: COSE_Sign1
            headers, Platform claims (including eat_profile), signature
      map key 44241: Realm evidence
        [263, byte string containing CBOR]
          CBOR tag 18: COSE_Sign1
            headers, Realm claims (including eat_profile), signature

44234 and 44241 are map keys, not CBOR tags. 263 is the content-format
number for application/eat+cwt. Both members are CWT EATs, even though
neither has the optional CWT tag 61 [3]. The Platform token binds the
Realm signing key, so the verifier needs both. In CCA direct mode,
the Realm member is a bound claims set, not a second signed token.

Intel TDX, DICE [4][5]:

    CBOR tag 61: CWT
      CBOR tag 18: COSE_Sign1
        protected header: signing algorithm
        unprotected header: X.509 certificate bag (x5bag, label 32)
        signed claims: eat_profile, REPORTDATA, measurements
        signature

This is one CWT EAT. The nine certificates in the sample are carried
in its header; they are not additional EATs. The sample carries the
challenge binding in REPORTDATA (claim -212), not eat_nonce (10).

Intel TDX, legacy DCAP [6]:

    Intel binary Quote (no CBOR tags)
      versioned header
      TD measurements and REPORTDATA
      quote signature and certification data

The distinction is at the outermost level: CCA returns a collection
containing CWT EATs, TDX DICE returns a single CWT EAT, and legacy
TDX returns a binary Quote. So each needs to be treated differently.

Any ideas?

[1] Arm CCA token draft, top-level wrapper:
https://datatracker.ietf.org/doc/html/draft-ffm-rats-cca-token-05#section-4.1

[2] CCA sample:
https://github.com/TrustedFirmware-M/tf-m-tools/blob/2508bc0da2e6e71ffc44700185743a3b7bf8d439/iat-verifier/tests/data/cca_example_token.cbor

[3] RFC 8392, optional CWT tag:
https://www.rfc-editor.org/rfc/rfc8392.html#section-6

[4] TDX DICE sample:
https://github.com/google/go-tdx-guest/blob/e38a164ba10ea0d4f8ec5411e121fca73c8c47e7/testing/testdata/quote_sample_dice.dat

[5] Intel TDX Module Extension for Quoting, Table 3.8:
https://cdrdv2-public.intel.com/874303/Intel-TDX-Module-Extension-for-Quoting-Service-874303-0001-26022026.pdf#page=19

[6] Intel TDX DCAP Quote format:
https://download.01.org/intel-sgx/latest/dcap-latest/linux/docs/Intel_TDX_DCAP_Quoting_Library_API.pdf#page=39
