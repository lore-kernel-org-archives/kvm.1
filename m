Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001093;
	b=ecyuYzhnVIFzY2V8shGXZjmhRfxR2aJVMEl74HdgdURhsT9WJdeYX4993ZFwri+qW5u2
	 +EqzbJChNEgg+FIg/TH9oFil5QBXTjFZ8gYHXEWVK3WNViapxnAt84k6KT5hT+eMudm+p
	 uC0DF8XFG5BfkdmEkUhJvwMoUYOUmaVA8rd7G+ewnwcq2Q3SOul6PomvUTE7F5XL/WEI5
	 zVAZYjKJWlCSK/7umHe2wyDvWIhGAVlf42P0oK3DK1qbxn2C+EwmRjwNRQDO+rlGhvLpZ
	 XCJ4Co6bh6y5ycvdgSU7CLOjXgOFPCOY/9fUQap4oXCU+5wpmW90nMuzTWId1OPIreQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8TaTEJVMW831LZq5YLyCJkuwQgPDpSYbLYTzVLthsSw=;
	b=HRTu1bd0UGAN9rF3ahYP16jdvMD5nTWc4t0VgiUAeBRaSpNZ4RHfeuAF+pqQkebTgx8Z
	 3iAIfUTCur9IvjcG9sbWIVie3UakuVX+erjolvM8q3WH5CRDZaG3916wzdNVOuLGFI5S0
	 BdCRQ8DGSuyRYU6g6Ogfwg2lJon6RSc478+QSUjaJ3GjWClBc1n/LG/1wDv4B7zkEQq8Q
	 MdEeLyLqSNGbHXpNB6UKie4EvWdkBoAEwPq3omGGiwUdr0t8ntuhx67eTwXMD1pR3U3YX
	 yNew+ENcJo4ZY/0O7xq46+OU1R59VXDgUTYOENYKYWA+bG/PNcztZKjBIxiCODhN1pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DhfBKPK4;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876F7606A32F
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 14:58:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 876F7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DhfBKPK4
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so9092235e9.2
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 06:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797001091; x=1797605891; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8TaTEJVMW831LZq5YLyCJkuwQgPDpSYbLYTzVLthsSw=;
        b=DhfBKPK4cwXPUmaHo+g85A9srZnfONsQ756I4ioK5jzMMFCDNgtPMhJvHG6NCSY6D6
         7IP3JYViywcoAwNiWnDbjCHvQhrUKYbL7CeyjboqIN0WUepq8tq9Y9WYBBuOIrs/dAdT
         dB337n+tMgJO+x3iwkRufGlnM/6XOvpc+UZbwDZIZ5irbXSq//hBAkNNAI8BGmkXsu1+
         wwIRQjsW2b4xlyX6CuB9M9SAc95B6LMQa7Pp/sqWDPqT+BqWDqwgcc08e3ItbwkOiHe6
         Ab9pz8W6gK//QVtKDXBC/dllVqQSc+MRy6P9Jn9UMhwkam175PTGye9hGdTXn/uRBCXX
         X9sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001091; x=1797605891;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8TaTEJVMW831LZq5YLyCJkuwQgPDpSYbLYTzVLthsSw=;
        b=G+T9GxDbphxZpJXUVAXgpYgpqkNrjWhlvHp9vSRcj9hNDpdpLamfy29B/UKyiKkDxN
         seHbRT6RQEGKucYZHKiIch1X3SD7t5YT4IBYzFwa30nPsgtSdVSI5FkbTyjpoGEBzdbM
         CXRGgVzP1eIdq+Ug4gNetFKVzJjdyyNEpoyGCApKkPgWhaZ8ChE42UpJFzwasvWC28Zf
         PcSCansqiWOrNyOAoPhIrhsEdgCWCx9ncSCLCe0+jAzE62U+XVyhCpA1TBGK+qrqiV4O
         duc0yS4bd87fcorniru7Nt+QXi7lpxvmfOJ8JPgSHsNVMgGwv8nBUa0zv7RRipZRw5I0
         LzPQ==
X-Forwarded-Encrypted: i=1; AL+hErEJaRiLXpelhx3z4BAEl+WZ0Js32SI3d5z+aw2eCjr8WBCApoIeD+kNiOXHOWmNZt/ewFc=@vger.kernel.org
X-Gm-Message-State: APuU4Z91uSZnjfR1tU7eOy6ycVKLAagWkVzB/D83sabVJQVWk1Wj0XDy
	fZWvFG/fxFu2IDzYhWckcUSf88Z2L4lgIkjmy3XeQnWSmDExXw/YqUvkM03eKCUTdtU=
X-Gm-Gg: AZFdTZcWwMHJ9NOBW+lAOTe1WZD1X7kWc8E7rjA++nir3bW1xpm787YabrbgXAA1xwd
	4dNGpltZ5d2Cb7jHwvq5nryoXtZINPDa6i3Vu2MjMwHNEATYLGvaa1slOJUrMODOuHUZAjr3njW
	EHPmKp18KepWj5tjOJt9og5EQOo66lGHx3IXyyLGo0/7ucnz2KM6myv6qnoNjG0CH86efRpzYM3
	B63aTWoaR1hRvzMm3pHbQj+iJsfrDIHUwxQCGzwe1iOI0Mdl0DLOqkNWHY6AzbDlnPazoRxWuZJ
	af29LZQXQv8NnQJaY9hyOqB+OmhxOvfU5LmfEKJFpCgkXoCwQACAoQ2qRgJ9zfofV5fOl9nEnEM
	5OKq1JpIPDDBQAi/pbL8nY4JJK+uSx/dhI8zcVTXzZDNpxKtyWujMU5+SofUn6/oE3Zpl1jMrPw
	HjdgiFjpOo4akeF5ox2cL62XhqmOPz/6s3wsfj4B80CDqeOEMWzQ8tYsO1QgJAfzUoB26BnDnNO
	d6TRKf4qRFrspLGD+RH8Mbf9299GXtsIAsbXQAebp96FhjnexyPPg3EoZIOr06f+poGH0OBBodY
	XwXN/+fyiTyuO+TLwSAadmcAQcjtAPqDx664nip1X6CPawHPMMY=
X-Received: by 2002:a05:600c:3e16:b0:4a2:133:45e1 with SMTP id 5b1f17b1804b1-4bc27a34069mr56077795e9.24.1797001090917;
        Fri, 11 Dec 2026 06:58:10 -0800 (PST)
Received: from [10.20.0.214] (ivokam.ddns.nbis.net. [109.121.139.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d7a70sm45466415e9.14.2026.12.11.06.58.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:58:10 -0800 (PST)
Message-ID: <744be9e2-8403-437d-8689-051334753169@suse.com>
Date: Fri, 11 Dec 2026 16:58:07 +0200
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
Subject: Re: [PATCH v3 5/8] KVM: TDX: Report maximum Quote size in TDX
 capabilities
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
 <20261204182022.324230-6-peter.fang@intel.com>
From: Nikolay Borisov <nik.borisov@suse.com>
Content-Language: en-US
Autocrypt: addr=nik.borisov@suse.com; keydata=
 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
In-Reply-To: <20261204182022.324230-6-peter.fang@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/4/26 20:18, Peter Fang wrote:
> Add a "quote_max_size" field to KVM_TDX_CAPABILITIES so userspace knows
> how big a Quote buffer should be for KVM_TDX_GET_QUOTE.
> 
> Quotes can have different size limits. They depend on the signing
> algorithms and platform configuration. A value of 0 means quoting isn't
> available in the TDX-Module.
> 
> Signed-off-by: Peter Fang <peter.fang@intel.com>
> ---
> v3:
>   - New patch.
> ---
>   arch/x86/include/uapi/asm/kvm.h | 4 +++-
>   arch/x86/kvm/vmx/tdx.c          | 6 ++++++
>   2 files changed, 9 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/x86/include/uapi/asm/kvm.h b/arch/x86/include/uapi/asm/kvm.h
> index 9326f48c0d377..ee32d5225985f 100644
> --- a/arch/x86/include/uapi/asm/kvm.h
> +++ b/arch/x86/include/uapi/asm/kvm.h
> @@ -1012,7 +1012,9 @@ struct kvm_tdx_capabilities {
>   	__u64 kernel_tdvmcallinfo_1_r12;
>   	__u64 user_tdvmcallinfo_1_r12;
>   
> -	__u64 reserved[250];
> +	__u64 quote_max_size;
> +
> +	__u64 reserved[249];
>   
>   	/* Configurable CPUID bits for userspace */
>   	struct kvm_cpuid2 cpuid;
> diff --git a/arch/x86/kvm/vmx/tdx.c b/arch/x86/kvm/vmx/tdx.c
> index 704a267e9f8be..5118498a3f351 100644
> --- a/arch/x86/kvm/vmx/tdx.c
> +++ b/arch/x86/kvm/vmx/tdx.c
> @@ -189,6 +189,8 @@ static void td_init_cpuid_entry2(struct kvm_cpuid_entry2 *entry, unsigned char i
>   static int init_kvm_tdx_caps(const struct tdx_sys_info_td_conf *td_conf,
>   			     struct kvm_tdx_capabilities *caps)
>   {
> +	u16 quoting_sessions, quoting_threads;
> +	u32 quoting_max_size;
>   	int i;
>   
>   	caps->supported_attrs = tdx_get_supported_attrs(td_conf);
> @@ -207,6 +209,10 @@ static int init_kvm_tdx_caps(const struct tdx_sys_info_td_conf *td_conf,
>   	for (i = 0; i < td_conf->num_cpuid_config; i++)
>   		td_init_cpuid_entry2(&caps->cpuid.entries[i], i);
>   
> +	if (tdx_quoting_enabled(&quoting_max_size, &quoting_sessions,
> +				&quoting_threads))
> +		caps->quote_max_size = quoting_max_size;

Those 3 members really start to look as if they have to be cached in 
tdx_sys_info in a sub-struct, similarly to how the rest of the config is 
done?

> +
>   	return 0;
>   }
>   

