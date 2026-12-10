Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796928366;
	b=1cTE6hgjY0HWX6o/tftegccSmlWJMmREgn5YFIiHPwUympKlgSpCrAJ90/Gky1ieWTwa
	 9pG1lhBKk6OaZu1KIAmH8eXWNYLc8tZK+rWPNpNdcrQN8Cupmd84Txpa/d32PjyMoTtjk
	 5t0B5HwNvj62Vrnx5+Qd2kZo0rOx3vuwak4IFL7sWDE34HSkMHhnXp13q5CzFTU7GbOEX
	 B24CROf/RHEhyQV13MxiMwH00SSLP/a1kgDxztHSnArVW6e/3W+Ym/mOvW9/hfDvlvTxb
	 jis4kPgASTSCUkHQLxjkE9LisLQvrtzakn4pge9KiS3yQkiMDWzinHPE3qeh7PFXrSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ivpHEfi9T8ipSxGp2SjJ3nGGXeZ/ewvU5Igt0RnNxGk=;
	b=gsZZtt14VdiQxx8MONCR5ldidGjnhTFeJtwSHIThzUADbFuf6POtGsTejcL48eHRKw+P
	 cKTTB4iL00yCNbLKCzddtGu157M/TRUNbexRssniP/rBAPUEYaaz9154vyjAtNMvqPU5c
	 ort3CEuCM4loopZlOr1jxF7E+BfIMSOOUyIzILDnZ5XcbICDSg6c9AfKOhxOpOOiqdC31
	 Z6UPP6T9qAXQlW7SfV9mh2sssEeGC0vyIQsxQ46qDU+xw1OtsrLwojDcG11EbpAnNQ44U
	 rphCH4Pz5+8Gu7Gd8pLLoEi0XwZdyNqGMIqoxkJ5aXf9sIX3qgTR+uRp4bO3nGZLSVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qcza9e/G";
	arc=fail smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5AC4606A31A
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 18:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5AC4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qcza9e/G
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b02653366bso111061fa.3
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 10:46:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796928364; cv=none;
        d=google.com; s=arc-20260327;
        b=kl8Z1TZZhownjswGhbNgeZiuwN/+2GsgGM5DdaARNU1GYDaZiiwkZ6ydvbwrDzmjMh
         +8QmKj4mqEFWt1O8DWppIz+u7ANPeP/C3wA+7W2RMhBbVRz8aVkuZisr8H72o5GFVSik
         kS1WATjyjJsB464hPXmBCSXFyDcZ1SF2En1IGTlbnalEuLKJ7IDafdYKnnsGNUAuTgES
         ESCYMrFIiEPxCW6TkI34IVbN2RcnAxDFdkwReJK9zrAO8EpVEBXYgxyo5k7BabCTiTXN
         lcpnqPeG0N7KziU9Vun3fQIqtbHl/nW+xys2GcY53XcOpS1u5z3HATUofPcqsEVwD/kb
         SMBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ivpHEfi9T8ipSxGp2SjJ3nGGXeZ/ewvU5Igt0RnNxGk=;
        fh=e1liccT+rGSvkQShzKeZrThdmEiyHUvrN0Eu0/Q+tA0=;
        b=EiM+yTPYWw5G6OOhtSahC5Mhy5kTzc9JFr6HgBq49oLtC05E1fAD7kO2RyV4J5z4Jv
         rIHVlx6d1FQaB+kxay94qrPWBjugim7Sx9AtljwIAYoZt8qGWIUtepIPbSHYI68UIZtl
         8K6ISvWRK5LFIhgMFXsMFYaOQ1pMnOR/3XJsyi7s8r+O0r4g25hv6t/oritFjgh+luYn
         JqmktY5CmdGuFix1GmbiqFjnReNSceELJrwwfMTA8Rnh/L6lF/v8skVprQTI0pcaB3oU
         GhPSwy6unsYcsLJ6/nLqIWoNGhvN/h4ERlnAxAZWP2lFXYVTE3fNAfPbS20exOi6My8n
         4Y5w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796928364; x=1797533164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ivpHEfi9T8ipSxGp2SjJ3nGGXeZ/ewvU5Igt0RnNxGk=;
        b=qcza9e/GolaFaUA32ZtC3Uxk3O8hUMWuw3HNXTghR0jp5zxuCvnQSVFm4B4ap4Bt5a
         j+jFw/lkrvtTq1HQF5OKW+E7/bj4wlcdgYjnzBtttV/uHqbYzdrGBcwHS9vRzk9K2A4W
         gT76KRHrDNffyA8kX1uhZolVYjVlC84vHUHo/K29iFFg9/p6YPb50tbsyevG+DIuZkOw
         8CCn6zcuw3k+yLuVklI9s+nI2AvmWRZxtxEqvJPMXC2izW7pUHWMuRXZXAMNNAzDnVbT
         9V5WkgcLs2yrKRo15WwgMk0M2P9UA4xK2eCbFIJgDBt/bkFE4cxHeYS9505gNSckyyJv
         6d4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928364; x=1797533164;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ivpHEfi9T8ipSxGp2SjJ3nGGXeZ/ewvU5Igt0RnNxGk=;
        b=NrUZJbcbWhMQUhPQ6hkQMO5WPi5VnhieNpGFaUEBpm+2uqj/4EYS6QiZu1dFXmgwvY
         fjQNrS7GMeJFs9QvlF/JXUHDm8M/W6OoNRs3alUMGuhFN4SUEsewQO+VSow1Bjkq6WK3
         RrLF9gUBrLhzaWEnO/mpa41wKpA2MdJswKT4+xrZ4pDFeua+vZlcRxVcXN4eI5HdPC+2
         2dpIJqJ13DLlxFPd/0SWR3PTV29r+fWgB3fFrW0Vqx/F8+hq1xLWkSEmhXgktj/SJ0mW
         nN4jQe8PGelpX25SS1EYBjXo92aPgiWrBLpeK7EdCnQgWvmAgISwh1nRgNITz4eNWcdf
         OkCg==
X-Forwarded-Encrypted: i=1; AL+hErGkKVTs9KtWRsJeZMrTs7/7Pu65jDqSmAASyRRRVhT7+Mh9JCXqBwsTJjKlaenWrq7vQdY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbcSetYKxtnevFSgz359edw00tqMOTbcnW2y/jGzj6tIHa7a76
	I4nFIscjq5cMd1zhvO8w7/+nwdGAI2+Pp7tjCyVlwJ2gh9ibJ38xtXelF7hHTwQrrs/3987Dn+S
	5InAir1J0IpvmPLoHb59v1fH6cNid/ik=
X-Gm-Gg: AZFdTZczMNfWIQyMBk2OOXs8CPVnWkMk/BlsltMlel2yUi+JZHJLVggazT/nwW3vgIb
	2Hxm/aE6qnu6ulG9bX+KkW4QU994/tXbMkGHBX2pNMKZoR+SW+r5y80t6Xek65N3ukHNtx6MPRD
	tBEMoIakU4hqmY5jkEr3fCYwxi9XKNsrvaqrQm6BwR5Mj444RnG68yQa2lsl3JlvSw0tGjzMIrd
	Oi/OcZK5xZNDZSHXibUrUsDtYvo8/QZFEtZs6c0lqSz4/c7jTwh91FLWRYWcyVDIJ22IQ7kPwuj
	nupTSAiIjB9YC7Bu76YTmg7pTGb9j3V8OYYZihCY+1cbCAeJqw0bZ5X3si6uJmKe9BqdUtXxbNe
	3qg54BzNgI51wYVgCc3bD3qrfJ3CJkkpKCDD7gXybJ4NTOMAx7/eEX8yAUxsc3pxD83Jn5NfMlT
	3gP/Qcyh1NeBJaHL0giKFlJYYEo1/CY4AliF2sBN9pon1+OL8cnF/pHWnPiC/9eEjShRxONstKV
	/2Dv7iALjRnYWhKHg2gyh48jWuBZRYNkQ3nbZ7C+MwSOB2eur49SxUXxVkEU6tAWwokIH10w9na
	D5HLPSQBWYfVCjMtyXI=
X-Received: by 2002:a05:6512:3b8e:b0:5c1:57b6:c731 with SMTP id
 2adb3069b0e04-5c5053f26c8mr52998e87.0.1796928363753; Thu, 10 Dec 2026
 10:46:03 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210154611.2648364-1-xinmengs@nvidia.com> <20261210154611.2648364-2-xinmengs@nvidia.com>
In-Reply-To: <20261210154611.2648364-2-xinmengs@nvidia.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 19:45:50 +0100
X-Gm-Features: Aa3M54qYQaq2gP2n-WcIzAl5VspcRjUbmP50TBPONy0ijr34lCF2lHLHply2TY4
Message-ID: <CANiq72=pQOHrTYdXFPA7DE57LJiTUL_wd=-uL9vx9_pE8ASVKw@mail.gmail.com>
Subject: Re: [PATCH v6 1/7] rust: uaccess: support bounded forward buffer traversal
To: Simon Song <xinmengs@nvidia.com>
Cc: dakr@kernel.org, acourbot@nvidia.com, kvm@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, nova-gpu@lists.linux.dev, 
	linux-pci@vger.kernel.org, alex@shazbot.org, jgg@nvidia.com, 
	yishaih@nvidia.com, skolothumtho@nvidia.com, kevin.tian@intel.com, 
	airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, 
	boqun.feng@gmail.com, gary@garyguo.net, bjorn3_gh@protonmail.com, 
	lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com, 
	tmgross@umich.edu, jhubbard@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com, 
	smitra@nvidia.com, kjaju@nvidia.com, alkumar@nvidia.com, ankita@nvidia.com, 
	aniketa@nvidia.com, kwankhede@nvidia.com, targupta@nvidia.com, 
	linux-kernel@vger.kernel.org, zhiwang@kernel.org, zhiw@nvidia.com, 
	boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org, 
	work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org, 
	dri-devel@lists.freedesktop.org, peter@colberg.org, 
	"Liam R. Howlett" <liam@infradead.org>, linux-mm@kvack.org, Lorenzo Stoakes <ljs@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 4:47=E2=80=AFPM Simon Song <xinmengs@nvidia.com> wr=
ote:
>
> VFIO PCI drivers need to bound user-buffer transfers delegated to C
> and traverse device-specific fields without fetching preceding bytes.
> UserSlice should cover that use without a separate VFIO buffer type.
>
> Suggested-by: Danilo Krummrich <dakr@kernel.org>
> Reviewed-by: Gary Guo <gary@garyguo.net>
> Reviewed-by: Danilo Krummrich <dakr@kernel.org>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>

Since they are public now, extending the documentation a bit could be
useful here, i.e. for which cases one would use them (and/or an
example) and what to look out.

But that can be added later:

Acked-by: Miguel Ojeda <ojeda@kernel.org>

Cheers,
Miguel
