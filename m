Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999512;
	b=BYN6/eVVeEfOW1Jn7sLl1bUQoCYFedjDUl4KWMsc9dii7AhhZ6fooh6UE4bVPhTOKHNc
	 UidY5houcmg5saL08PcXSkAFYDZIJPHzD5MOTH8OKMgEPLDaSOfW+PxDaHFLmUahWfsd2
	 7SCk2TB/12BZjRsfhK60TpN8LTlv+TKrY4aPTRDoNMpZDt/+G+uFs5hpAI//1nDL4DyY4
	 IjGnlSBw8qeyApLGGArJMnwC2Pqz3eblPDXMhasc9Hvgx2ffF277Edsg41eS28g2Pn8Yj
	 OMV61hW/ZoYrDERdQZMakzmnvrd3QAV05LfKSfTxfUF7tX+h0OXHtaObmKeZVBCps9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xLlAqpksBBHc6WEiV0j9VcNEa2Acr59nrq+N6Hh7MC0=;
	b=vHvYmfTwlQygrNcRuYCLSoavZtj0CzkbhzMcFRfoKkHg8tpyTA3dNM49tuOT2QZalNnT
	 kC4bJe9z0/zkx9M2BZjmG6koTUK1y5UNAtSjbH633NzK9J0d1Hf46ruZzLl5x8U61xkxO
	 44g2WtfFHxtAbsOrJgDMqhEkMmbJpXfazFMG50OlGBkgZN2KRxY3xr5Y26jLWzdlm5VoW
	 OHtGC3J14SqC3cYfPLyJAWJgwAc6JSg90PMLpFWAy9kFlfsC2PDftMybdVW6LR+fot3xS
	 Tg1CaIbJHJKHipgZ69vAdjs2if90l8keoqQXDEDIz/ZnHI2wQcm4C3LfkWBt81nQ+2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=JGgCWZDy;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D62606A325
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 14:31:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51D62606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=JGgCWZDy
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc29f6040eso5525375e9.0
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 06:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796999510; x=1797604310; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xLlAqpksBBHc6WEiV0j9VcNEa2Acr59nrq+N6Hh7MC0=;
        b=JGgCWZDybmRxeFHv7NPsu4zfDfpkKsTKSaCZGmkrMnbeXn53cQTXl6Qcr+YBWJu+x/
         jhF/2XHtVqLPE2jU/GrBTrJ8XZHKmzNtEbUmnjuQ0KzkvKWNvOQpY8ZiB/V7Sn/TWtlV
         m073cp0D6T2ma+BTXR5x+c+REglbd4LkT0Ix4zMow/nrTIftHuxBD6CfBBskgK/IzR+9
         Q1Z7FyHrAQb69QHGFM8ieIJ1uUzifdzqdm29qSgmPIgP9h2MMSLyE0tol51Fsnf1HfW0
         9b7aVb/GmKyQs7fxow+MqbbrjRurdPEVTysYTABmGjsAx1S7j6W/Tovfw3ZSlbawllCi
         DdCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999510; x=1797604310;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xLlAqpksBBHc6WEiV0j9VcNEa2Acr59nrq+N6Hh7MC0=;
        b=aO6OkGU8S9oXSyIVyEFSE4IzRTlfyuCjU3CeHzcYx0Ummz/99sbVZ9wFuXDr73DeRm
         zfxQpTwmMxsuKqL/VOdjmerUCU3e5uNm/Ne/efF6KrUXu63/i5fR++/6F+RMVgbKGvwq
         1ql6xLYo7IMHyo4m2nrv/UqFQxN8DaF9jyNZiVld+J/BvARzlJbs7McrVGXxdPVAfYNm
         66Svg8hHjtnTPIGMNhm16Tn1jlSnsC0+la3JxHL+WtqNzes3gniFU/FAmqzP8oL7yOlT
         8gTNAx/WuodOqiYrhutoX6TlSxR7sTAvMtvhl+lr6Hc05lz7eWwectnZYrFRQA70r2Jh
         q+7g==
X-Forwarded-Encrypted: i=1; AL+hErGiB+BEi/8PJMGpTrIlJVMRGalOLrYG6y/ITmRzQCV5NL/XwhH/F8A1YImK6BB4qNknAwo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8YzhN5HXwWk+f/6V4Fc4OzQ3I1kBcs5Wv6OswedzDxpTQbZebZ
	haK8vKCJ4rmd/tSXPnS2m0VDUn2q29BxgtFYFa+P55jnR1T3pan6MLrgFFW8qb8gvhk=
X-Gm-Gg: AZFdTZeXcYbmt69A2Z/oW7HmNsH2BDWXrlrg4gfgfSQcn3jLKYESX+tSsok9cUWuLQG
	L4NkFXfxJWPxHExXJkhAHsa9qj/ShoLw9zZ4TlEL1Va0kpwkIqe0h3nBJA33g07kcRKg3mYBp6o
	eoRHUXquCzOxopSwcHPPyejVxcCWsM0Xz4ZiYZGL9dEhidDdDN8yZD0lzfevhw+OqTeLOKid2O6
	MxlmiMrW2vbpFyC3/+7cC4z1vQXM5B4IS7YvUPTmU7UdMm/brcnzKqbOuJvrspUAsjgO3a82K28
	MhQyBMTwpECqFsSxjrNz71CkKFiOLULQ0p7A3IG7KlUch3w+MlJmGNtjj8n44gMEn1uKOF3bnsH
	fNEZbcVlxEXJ3muNURr1eN81jVw/7VREhQufouqrJTEiBRSq6TR7U0MUd9qgnyUhPB9AEjfRbL9
	67y9ut7Y5TZ1dVHLkZXGbE6BWkp9NEdP20tUWivdYQqrgmBMEWtL0a9gQjRx/0MROZ2NJ5+Z0WU
	mMY0tH+V25PZjCUJOiVa+DVU0CTtm3e+qo0zNtbS5njwJnlNEh84gBI9vIV4EXoX3onNYYbDxp7
	W+K9cRtBUKLdAbpUob+U/4/BCq1Jm29t69G0kduJUoYR/EgPhIE=
X-Received: by 2002:a05:600c:6216:b0:4a6:30c3:1114 with SMTP id 5b1f17b1804b1-4bc27a06bfemr58923195e9.12.1796999509578;
        Fri, 11 Dec 2026 06:31:49 -0800 (PST)
Received: from [10.20.0.214] (ivokam.ddns.nbis.net. [109.121.139.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a469adasm56919105e9.4.2026.12.11.06.31.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:31:49 -0800 (PST)
Message-ID: <73530924-f5e0-4257-9114-b59171a85ebd@suse.com>
Date: Fri, 11 Dec 2026 16:31:46 +0200
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 4/8] KVM: TDX: Add KVM_TDX_GET_QUOTE sub-ioctl for
 quoting
To: Peter Fang <peter.fang@intel.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, Kiryl Shutsemau <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, linux-kernel@vger.kernel.org,
 linux-coco@lists.linux.dev, kvm@vger.kernel.org,
 Xu Yilun <yilun.xu@linux.intel.com>, Jason Gunthorpe <jgg@nvidia.com>,
 Tony Lindgren <tony.lindgren@linux.intel.com>, Chao Gao
 <chao.gao@intel.com>, Xiaoyao Li <xiaoyao.li@intel.com>,
 Binbin Wu <binbin.wu@linux.intel.com>, Sohil Mehta <sohil.mehta@intel.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Kishen Maloor <kishen.maloor@intel.com>,
 Elena Reshetova <elena.reshetova@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-5-peter.fang@intel.com>
From: Nikolay Borisov <nik.borisov@suse.com>
Content-Language: en-US
Autocrypt: addr=nik.borisov@suse.com; keydata=
 xsFNBGcrpvIBEAD5cAR5+qu30GnmPrK9veWX5RVzzbgtkk9C/EESHy9Yz0+HWgCVRoNyRQsZ
 7DW7vE1KhioDLXjDmeu8/0A8u5nFMqv6d1Gt1lb7XzSAYw7uSWXLPEjFBtz9+fBJJLgbYU7G
 OpTKy6gRr6GaItZze+r04PGWjeyVUuHZuncTO7B2huxcwIk9tFtRX21gVSOOC96HcxSVVA7X
 N/LLM2EOL7kg4/yDWEhAdLQDChswhmdpHkp5g6ytj9TM8bNlq9I41hl/3cBEeAkxtb/eS5YR
 88LBb/2FkcGnhxkGJPNB+4Siku7K8Mk2Y6elnkOctJcDvk29DajYbQnnW4nhfelZuLNupb1O
 M0912EvzOVI0dIVgR+xtosp66bYTOpX4Xb0fylED9kYGiuEAeoQZaDQ2eICDcHPiaLzh+6cc
 pkVTB0sXkWHUsPamtPum6/PgWLE9vGI5s+FaqBaqBYDKyvtJfLK4BdZng0Uc3ijycPs3bpbQ
 bOnK9LD8TYmYaeTenoNILQ7Ut54CCEXkP446skUMKrEo/HabvkykyWqWiIE/UlAYAx9+Ckho
 TT1d2QsmsAiYYWwjU8igXBecIbC0uRtF/cTfelNGrQwbICUT6kJjcOTpQDaVyIgRSlUMrlNZ
 XPVEQ6Zq3/aENA8ObhFxE5PLJPizJH6SC89BMKF3zg6SKx0qzQARAQABzSZOaWtvbGF5IEJv
 cmlzb3YgPG5pay5ib3Jpc292QHN1c2UuY29tPsLBkQQTAQoAOxYhBDuWB8EJLBUZCPjT3SRn
 XZEnyhfsBQJnK6byAhsDBQsJCAcCAiICBhUKCQgLAgQWAgMBAh4HAheAAAoJECRnXZEnyhfs
 XbIQAJxuUnelGdXbSbtovBNm+HF3LtT0XnZ0+DoR0DemUGuA1bZAlaOXGr5mvVbTgaoGUQIJ
 3Ejx3UBEG7ZSJcfJobB34w1qHEDO0pN9orGIFT9Bic3lqhawD2r85QMcWwjsZH5FhyRx7P2o
 DTuUClLMO95GuHYQngBF2rHHl8QMJPVKsR18w4IWAhALpEApxa3luyV7pAAqKllfCNt7tmed
 uKmclf/Sz6qoP75CvEtRbfAOqYgG1Uk9A62C51iAPe35neMre3WGLsdgyMj4/15jPYi+tOUX
 Tc7AAWgc95LXyPJo8069MOU73htZmgH4OYy+S7f+ArXD7h8lTLT1niff2bCPi6eiAQq6b5CJ
 Ka4/27IiZo8tm1XjLYmoBmaCovqx5y5Xt2koibIWG3ZGD2I+qRwZ0UohKRH6kKVHGcrmCv0J
 YO8yIprxgoYmA7gq21BpTqw3D4+8xujn/6LgndLKmGESM1FuY3ymXgj5983eqaxicKpT9iq8
 /a1j31tms4azR7+6Dt8H4SagfN6VbJ0luPzobrrNFxUgpjR4ZyQQ++G7oSRdwjfIh1wuCF6/
 mDUNcb6/kA0JS9otiC3omfht47yQnvod+MxFk1lTNUu3hePJUwg1vT1te3vO5oln8lkUo9BU
 knlYpQ7QA2rDEKs+YWqUstr4pDtHzwQ6mo0rqP+zzsFNBGcrpvIBEADGYTFkNVttZkt6e7yA
 LNkv3Q39zQCt8qe7qkPdlj3CqygVXfw+h7GlcT9fuc4kd7YxFys4/Wd9icj9ZatGMwffONmi
 LnUotIq2N7+xvc4Xu76wv+QJpiuGEfCDB+VdZOmOzUPlmMkcJc/EDSH4qGogIYRu72uweKEq
 VfBI43PZIGpGJ7TjS3THX5WVI2YNSmuwqxnQF/iVqDtD2N72ObkBwIf9GnrOgxEyJ/SQq2R0
 g7hd6IYk7SOKt1a8ZGCN6hXXKzmM6gHRC8fyWeTqJcK4BKSdX8PzEuYmAJjSfx4w6DoxdK5/
 9sVrNzaVgDHS0ThH/5kNkZ65KNR7K2nk45LT5Crjbg7w5/kKDY6/XiXDx7v/BOR/a+Ryo+lM
 MffN3XSnAex8cmIhNINl5Z8CAvDLUtItLcbDOv7hdXt6DSyb65CdyY8JwOt6CWno1tdjyDEG
 5ANwVPYY878IFkOJLRTJuUd5ltybaSWjKIwjYJfIXuoyzE7OL63856MC/Os8PcLfY7vYY2LB
 cvKH1qOcs+an86DWX17+dkcKD/YLrpzwvRMur5+kTgVfXcC0TAl39N4YtaCKM/3ugAaVS1Mw
 MrbyGnGqVMqlCpjnpYREzapSk8XxbO2kYRsZQd8J9ei98OSqgPf8xM7NCULd/xaZLJUydql1
 JdSREId2C15jut21aQARAQABwsF2BBgBCgAgFiEEO5YHwQksFRkI+NPdJGddkSfKF+wFAmcr
 pvICGwwACgkQJGddkSfKF+xuuxAA4F9iQc61wvAOAidktv4Rztn4QKy8TAyGN3M8zYf/A5Zx
 VcGgX4J4MhRUoPQNrzmVlrrtE2KILHxQZx5eQyPgixPXri42oG5ePEXZoLU5GFRYSPjjTYmP
 ypyTPN7uoWLfw4TxJqWCGRLsjnkwvyN3R4161Dty4Uhzqp1IkNhl3ifTDYEvbnmHaNvlvvna
 7+9jjEBDEFYDMuO/CA8UtoVQXjy5gtOhZZkEsptfwQYc+E9U99yxGofDul7xH41VdXGpIhUj
 4wjd3IbgaCiHxxj/M9eM99ybu5asvHyMo3EFPkyWxZsBlUN/riFXGspG4sT0cwOUhG2ZnExv
 XXhOGKs/y3VGhjZeCDWZ+0ZQHPCL3HUebLxW49wwLxvXU6sLNfYnTJxdqn58Aq4sBXW5Un0Q
 vfbd9VFV/bKFfvUscYk2UKPi9vgn1hY38IfmsnoS8b0uwDq75IBvup9pYFyNyPf5SutxhFfP
 JDjakbdjBoYDWVoaPbp5KAQ2VQRiR54lir/inyqGX+dwzPX/F4OHfB5RTiAFLJliCxniKFsM
 d8eHe88jWjm6/ilx4IlLl9/MdVUGjLpBi18X7ejLz3U2quYD8DBAGzCjy49wJ4Di4qQjblb2
 pTXoEyM2L6E604NbDu0VDvHg7EXh1WwmijEu28c/hEB6DwtzslLpBSsJV0s1/jE=
In-Reply-To: <20261204182022.324230-5-peter.fang@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/4/26 20:18, Peter Fang wrote:
> Add a new VM sub-ioctl, KVM_TDX_GET_QUOTE, so userspace can generate a
> DICE-based Quote through the TDX-Module if it supports quoting.
> 
> To convert the guest's local report into a remotely verifiable Quote,
> the host currently forwards the guest's GetQuote request to an SGX
> Quoting Enclave in userspace. Now the host can also request a DICE-based
> Quote from the TDX-Module. These Quotes leverage Intel's security
> hardware, such as the S3M, so they work without SGX. The GetQuote flow
> remains unchanged, so existing TDX setups can continue to work.

nit: AFAIU The last sentence should mean that the introduction of the 
new flow doesn't break/modify the old-school one, right? If that's the 
case how about you refer to this as "the old flow" rather than as "The 
GetQuote flow". Or if you want to convey that the new flow retains the 
GetQuore portion in the guest say so but explicitly.


> 
> The TDX-Module needs its internal TD states to generate a Quote, so the
> quoting SEAMCALL (TDH.QUOTE.GET) takes the TD's TDR page as input. Make
> KVM_TDX_GET_QUOTE a TDX VM sub-ioctl accordingly.

That paragraph doesn't convey any useful information that is not obvious 
from looking at the code, I suggest you remove it.
> 
> Only allow quoting after the TD is finalized, so it doesn't bump into
> the TD build ioctls. These ioctls use SEAMCALLs that take an exclusive
> lock on the TD, so the quoting SEAMCALL can't take a shared lock at the
> same time. Doing so could fail a build-time SEAMCALL and bug the VM.

Too much implementation detail that is specific to the tdx module, just 
state that quoting is exepcted to work after a VM has been finalized - 
which actually should be self-explanatory.

> 
> Use a plain read for the TD state without tdx_vm_state_guard. The read
> could race with the following:
> 
>    - KVM_TDX_INIT_VM: sets the state to initialized, so a racy read would
>      never observe a finalized state. Updating the state only changes its
>      lowest byte, so this is true even with a torn access.
>    - KVM_TDX_FINALIZE_VM: the only place that sets the state to
>      finalized, which is the stable state of a running TD.
> 
> Being a VM ioctl like KVM_TDX_FINALIZE_VM, KVM_TDX_GET_QUOTE's
> observation of the TD state is governed by the VFS layer. Dropping and
> grabbing a reference to the VM file have release and acquire semantics.
> This guarantees that if userspace calls KVM_TDX_GET_QUOTE after
> KVM_TDX_FINALIZE_VM returns, it must observe the state change fully. A
> racy userspace implementation would at worst fail with -EINVAL, which
> just means "not ready yet".

Rather than go into all those details about racing and VFS and semantics 
how about simply stating that quoting is supported on a well-formed VM 
and be done with it. Also the explanation above is stated again in the 
code. Just leave it as a comment in the code rather than repeating 
implementation detail here. I guess the stupid LLM did it....


> 
> Add a mutex to allow one Quote request per TD at a time. This lets the
> checks at TDX init guarantee that quoting sessions never run out when
> there is no oversubscription of TDs. Each request has a unique "session
> ID", so create a session ID allocator to support concurrent requests. To
> keep the uABI predictable, always use the number of logical CPUs as the
> session limit, since userspace has no way of knowing how many sessions
> the TDX-Module actually supports. If userspace decides to oversubscribe
> TDs, it must be prepared to handle -EBUSY, as KVM could run out of
> quoting sessions in this case.
> 
> The TDX-Module takes quoting data blobs in pages. Rather than having to
> support unaligned data in the uABI in perpetuity, require both the
> report and the Quote blobs to be page-aligned from day one. This gives
> KVM the freedom to change its implementation underneath later (e.g. pin
> the report with GUP) without breaking userspace.
> 
> Pin the Quote buffer with GUP. DICE-based Quotes can reach several
> megabytes in size [1], so using bounce buffers could at worst mean
> gigabytes of kernel memory to shuffle data around on a large system.

That last paragraph is way too LLMy. How about something along the lines 
of :

"Use GUP to pin the pages required for the quote buffer as a way to 
minimize memory usage. Since DICE-based quotes can reach several 
megabytes in size [1], on busy hosts with a high number of attestation 
requests, the required kernel memory could reach gigabytes. "

> 
> Signed-off-by: Peter Fang <peter.fang@intel.com>
> Link: https://lore.kernel.org/all/20260211001712.1531955-1-sathyanarayanan.kuppuswamy@linux.intel.com/ # [1]
> ---
> v3:
>   - Redesign the Quote generation path. Keep the GetQuote flow unchanged,
>     and let userspace request a Quote with the new KVM_TDX_GET_QUOTE
>     sub-ioctl. [Sean, Rick]
>   - Allow one Quote request per TD at a time, and support concurrent
>     requests across TDs. [Sean]
> ---
>   arch/x86/include/uapi/asm/kvm.h |  12 +++
>   arch/x86/kvm/vmx/tdx.c          | 152 ++++++++++++++++++++++++++++++++
>   arch/x86/kvm/vmx/tdx.h          |   6 ++
>   3 files changed, 170 insertions(+)
> 
> diff --git a/arch/x86/include/uapi/asm/kvm.h b/arch/x86/include/uapi/asm/kvm.h
> index 00ce265391e11..9326f48c0d377 100644
> --- a/arch/x86/include/uapi/asm/kvm.h
> +++ b/arch/x86/include/uapi/asm/kvm.h
> @@ -980,6 +980,7 @@ enum kvm_tdx_cmd_id {
>   	KVM_TDX_INIT_MEM_REGION,
>   	KVM_TDX_FINALIZE_VM,
>   	KVM_TDX_GET_CPUID,
> +	KVM_TDX_GET_QUOTE,
>   
>   	KVM_TDX_CMD_NR_MAX,
>   };
> @@ -1017,6 +1018,17 @@ struct kvm_tdx_capabilities {
>   	struct kvm_cpuid2 cpuid;
>   };
>   
> +struct kvm_tdx_get_quote {
> +	__u64 report_uaddr;
> +	__u64 report_size;
> +
> +	__u64 quote_buf_uaddr;
> +	__u64 quote_buf_size;
> +	__u64 quote_size;
> +
> +	__u64 reserved[27];
> +};
> +
>   struct kvm_tdx_init_vm {
>   	__u64 attributes;
>   	__u64 xfam;
> diff --git a/arch/x86/kvm/vmx/tdx.c b/arch/x86/kvm/vmx/tdx.c
> index 4ccb41f002dff..704a267e9f8be 100644
> --- a/arch/x86/kvm/vmx/tdx.c
> +++ b/arch/x86/kvm/vmx/tdx.c
> @@ -58,6 +58,8 @@ module_param_named(tdx, enable_tdx, bool, 0444);
>   
>   static const struct tdx_sys_info *tdx_sysinfo;
>   
> +static DEFINE_IDA(tdx_quoting_ida);
> +
>   void tdh_vp_rd_failed(struct vcpu_tdx *tdx, char *uclass, u32 field, u64 err)
>   {
>   	KVM_BUG_ON(1, tdx->vcpu.kvm);
> @@ -658,6 +660,8 @@ int tdx_vm_init(struct kvm *kvm)
>   	 */
>   	kvm->max_vcpus = min_t(int, kvm->max_vcpus, num_present_cpus());
>   
> +	mutex_init(&kvm_tdx->quote_lock);
> +
>   	kvm_tdx->state = TD_STATE_UNINITIALIZED;
>   
>   	return 0;
> @@ -2363,6 +2367,146 @@ static int tdx_get_capabilities(struct kvm_tdx_cmd *cmd)
>   	return ret;
>   }
>   
> +/*
> + * No need to take tdx_vm_state_guard here. Quoting takes TD locks as shared, so
> + * it doesn't run up against any other runtime SEAMCALLs.
> + */
> +static int tdx_td_get_quote(struct kvm *kvm, struct kvm_tdx_cmd *cmd)
> +{
> +	struct kvm_tdx *kvm_tdx = to_kvm_tdx(kvm);
> +	struct kvm_tdx_get_quote __user *ugq;


'ugq' is an awful name.... Could be something like "context" or 
"quote_context", whatever, just something more descriptive than 3 
letters....


> +	int num_quote_pages, ret, session_id;
> +	struct kvm_tdx_get_quote gq;
> +	struct page **quote_pages;
> +	u16 sessions, threads;
> +	u32 max_quote_size;
> +	u64 quote_size;
> +	void *report;
> +
> +	if (cmd->flags)
> +		return -EINVAL;
> +
> +	/*
> +	 * TDH.QUOTE.GET needs the TD locks, so avoid colliding with
> +	 * build-time SEAMCALLs that lock the TD exclusively.
> +	 *
> +	 * The VFS syscall path guarantees that any VM ioctl issued after
> +	 * KVM_TDX_FINALIZE_VM succeeds observes the state change fully. It also
> +	 * ensures that tdx_vm_destroy() can't run and reset the state while
> +	 * this call is in progress.
> +	 */
> +	if (kvm_tdx->state != TD_STATE_RUNNABLE)
> +		return -EINVAL;
> +
> +	/* Grab the lock early to throttle the TD before pinning memory */
> +	if (mutex_lock_killable(&kvm_tdx->quote_lock))
> +		return -EINTR;
> +
> +	if (!tdx_quoting_enabled(&max_quote_size, &sessions, &threads)) {
> +		ret = -EINVAL;
> +		goto out_unlock;
> +	}

Those values are unlikely to change, how about we cache them on TDX init 
and use the cache rather than constantly going to the tdx module?

> +
> +	ugq = u64_to_user_ptr(cmd->data);
> +
> +	if (copy_from_user(&gq, ugq, sizeof(gq))) {
> +		ret = -EFAULT;
> +		goto out_unlock;
> +	}
> +
> +	if (memchr_inv(gq.reserved, 0, sizeof(gq.reserved))) {
> +		ret = -EINVAL;
> +		goto out_unlock;
> +	}

Rather than checking if it's zeroed, just zero it out explicitly.


> +
> +	/* The TDX-Module takes the report in a single 4K page */
> +	if (!PAGE_ALIGNED(gq.report_uaddr) || gq.report_size > PAGE_SIZE) {
> +		ret = -EINVAL;
> +		goto out_unlock;
> +	}


Move the checks for gq.quote_buf_uaddr here .
> +
> +	report = kmalloc(PAGE_SIZE, GFP_KERNEL);
> +	if (!report) {
> +		ret = -ENOMEM;
> +		goto out_unlock;
> +	}
> +
> +	if (copy_from_user(report, u64_to_user_ptr(gq.report_uaddr),
> +			   gq.report_size)) {
> +		ret = -EFAULT;
> +		goto out_free_report;
> +	}
> +
> +	/* Avoid pinning an unreasonable number of pages */
> +	gq.quote_buf_size = umin(gq.quote_buf_size, max_quote_size);
> +
> +	if (!PAGE_ALIGNED(gq.quote_buf_uaddr) || !gq.quote_buf_size) {
> +		ret = -EINVAL;
> +		goto out_free_report;
> +	}
> +


<snip>

