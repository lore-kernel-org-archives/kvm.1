Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355822;
	b=STW7ipktlVYmTwQhDe+GLW1i3G7UbcOqHyRabekjIyMyW20iMQz8s5brcfaG58I5zU5P
	 pJIci/ZLDGDNrKKRdWcrZxC5AP7zQKCAxXccW5RjxPYX13hsb8CTXqKkMlMONwVomST/q
	 eJTjOx8Zzr4HXXexOQqFaXJDT6Fx/K+2mmVr9a577PU/WM7O8mbBQdTgy6VHES6eDeVjq
	 Qq0dORnN7S9RW56NILDbR8ZozX0pD4WlTf/6FkNtGCXHPZKKpl9BDkSOMmwviZhAXg0lQ
	 C0cP7/py+z1kIZ9tc/d6PXQuynQaGQ9Nod+fx1xHr5nhDdiYuliKacuEG7hzBuly4fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NSl6FzPTEq58lfAf0bucytefPlTDtqdh6yRukqdu4JA=;
	b=kXumRY6Nc6XJTTI5mxmF1nDhFhGZSvUVtJTu4BBfbqgL88r8cgJGTbEQNka5r+txo4fi
	 FmQdzl5sD3eb238zTI0kJ91PVPTs1/QpFhLgILVsiL4ldFgER5twUHeZuvz5ZXcIH3xz3
	 kx3O/208htBOm/Bdg5a5jF1+ZITVIjyIxW44sw54oVMcGicc21n8b9hkGvWmhCLJqFe9s
	 bd2nI4AtnIzAcBg9IsWHmW2n3gls44t14xvKJ9dofCqdobEphiRsLCRYn9+DApBoNJPaz
	 DwmW0EtP2JhA0HqqvSE/gKuzjegm9TvMSn/w9pE0WAwyPKZofUAWZRf0EFuq4mUBUhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=WDEP6YQX;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66948606A322
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 17:30:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66948606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=WDEP6YQX
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so729586f8f.3
        for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 09:30:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797355820; x=1797960620; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NSl6FzPTEq58lfAf0bucytefPlTDtqdh6yRukqdu4JA=;
        b=WDEP6YQXwiDJJpKY7px64g5SnlfcfbvAbEM2pW+hvikuODCFxA/n2BMqf6j7LnateL
         lAE0c9je3NyNA8mZCLBWMCRJA+3SerC/6b4ZsA1/BnOWH+Sdg0KSIRA1T2fwHx1BH7lB
         b/RJVZJNCbuLpnOCwjhMDyUVGtBZqVpb50XHwdaE+gGEaVz/zRdxwmjnwZjtgQpXWnSB
         AvtndAoF/76GTCcT2PWVpW/n62NNnQqQYLGcW9eJ6cRyNsiQKG0MQw9seNqQBUiOAov9
         m2zvuKbwq3GAUA5Hrbic3UEkz8awrYulS9m/3X8vFU+FI9HcnjzyN0UKGLAXcr8r1yhe
         eVXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355820; x=1797960620;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NSl6FzPTEq58lfAf0bucytefPlTDtqdh6yRukqdu4JA=;
        b=bIid+QIiWhpDYOToJeH/vWLKPI/WJrQM36iwij+fw8FV1VOjJjCfPt603sSKYyFZan
         WerbAA/gdU4+QzunXQvlUNQ7nDAYHMR1PaBwVP20bdAooyugMwK52j07akVrwuG3oe9S
         zNy8Y5H955g2H8Yx26JDup15UF2aR58i/gMyWI+iJ5/3MLFqdX8gG/t75C4W8rb1JLtI
         Qbq+1IcsdHIqWMhA0Ap9W8Rpr++FSw9bs6boEWvUkoTvukqoSNUHimgEMJOQrqk4+huI
         Er0ZKgOIHexm0/un6+PEXtoQdBZiaD3qlycdR7OTrcCc1vmiTxf79wbmQVkqIhzy/Ud9
         UkeQ==
X-Forwarded-Encrypted: i=1; AL+hErEunBL1lRV8wgyf3IueFPunNJvE2n7mq9T+GpujX2Eaq65iLMjmu0dk4Ib/DeD9vpFJpvs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGQip3sVxhttvtytaZcZFfiCeFpeU0C3Yr75CUKAiw0PZQJ/NV
	1uXG4GHg52+1TU6AYeZpuiUfPC12qeV7Y8pemzdkKV9VX432d+Enn3AOsHP5YE+Oomg=
X-Gm-Gg: AZFdTZd2oTJVnV6T1FqtsYygEpXH3ZOKR2aa1vXLrQVfzuIXVh73UwpLbIsc7ONSmym
	u07ZNUWV5SqKK76POGjxMW9L7Fo0s01mZjsn8QZSXy9AfrZJXw22BRI33MkY+a8jEeWBp/IJ/Jh
	gwILIRvvQKE1vgNvXcOznIGlPJitwpHIFQqpX0Ye8ok8beGJrRnnsuIs4XgDiVhUSnuTCA/u9ec
	jhUMV3tGA5fDFuwBMOf8yOxzRpH0JeIHQld7yVVpyhwEfiTNfUnM/72yPquayBq4VZ/+uhqrbma
	2bvNhk3U1aa4bI93BXIg+ek7WikMyglhA+XNd3xkgOdu7swYmYK8lLPCTQ6/PdaZHUh39bM28LO
	JcYv7ZwRc2f4WdctKAZ/SqsQvG/tJZO/9MWnZMkuPWV5Tmzx/q7Y0W+rwEW6RDqu2LPV0T9KDUK
	4iJhJ4h5UCUvdlEgo7KUAYtWwbtCV4tj8b52DWtD5P0E1jqGQaO7Q12IvhxaxrSOA8bFW3Ilt0i
	6yPQh6tOada/Qw3PocVzFYctZQOvBBDPrYhWiBi/ztpO9vC9gqrZix5r/jOovDgTEh1zvbAbBEp
	fYlmuQk6lXBHeNACOHo0PXn0lU4OGfO09sqIq8byiaskcoEy7OA72WDPr7dmRyyybU5brU23WPG
	aSE8efvJY7k0sm+gH9BDB
X-Received: by 2002:a05:6000:2908:b0:4e4:93e9:6bbe with SMTP id ffacd0b85a97d-4e55a6e4bb5mr18810591f8f.33.1797355819685;
        Tue, 15 Dec 2026 09:30:19 -0800 (PST)
Received: from [192.168.0.20] (nborisov.ddns.nbis.net. [85.187.216.251])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e42947bsm4888615f8f.16.2026.12.15.09.30.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 09:30:19 -0800 (PST)
Message-ID: <77408748-ac8d-4d18-8a51-a394eac53d62@suse.com>
Date: Tue, 15 Dec 2026 19:30:17 +0200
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
Subject: Re: [PATCH v3 6/8] KVM: TDX: Document KVM_TDX_GET_QUOTE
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
 <20261204182022.324230-7-peter.fang@intel.com>
From: Nikolay Borisov <nik.borisov@suse.com>
Content-Language: en-US
Autocrypt: addr=nik.borisov@suse.com; keydata=
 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
In-Reply-To: <20261204182022.324230-7-peter.fang@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 4.12.26 г. 20:18 ч., Peter Fang wrote:
> Document the KVM_TDX_GET_QUOTE command, which lets userspace request
> DICE-based Quotes from the TDX module, without using a Quoting Enclave
> on the host.
> 
> Signed-off-by: Peter Fang <peter.fang@intel.com>
> ---
> v3:
>   - New patch based on the redesigned Quote generation path.
> ---
>   Documentation/virt/kvm/api.rst           | 21 ++++++-----
>   Documentation/virt/kvm/x86/intel-tdx.rst | 47 +++++++++++++++++++++++-
>   2 files changed, 58 insertions(+), 10 deletions(-)
> 
> diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/api.rst
> index e95c9cda085d9..f6418e91aa3e4 100644
> --- a/Documentation/virt/kvm/api.rst
> +++ b/Documentation/virt/kvm/api.rst
> @@ -7561,15 +7561,18 @@ inputs and outputs of the TDVMCALL.  Currently the following values of
>   ``nr`` are defined:
>   
>    * ``TDVMCALL_GET_QUOTE``: the guest has requested to generate a TD-Quote
> -   signed by a service hosting TD-Quoting Enclave operating on the host.
> -   Parameters and return value are in the ``get_quote`` field of the union.
> -   The ``gpa`` field and ``size`` specify the guest physical address
> -   (without the shared bit set) and the size of a shared-memory buffer, in
> -   which the TDX guest passes a TD Report.  The ``ret`` field represents
> -   the return value of the GetQuote request.  When the request has been
> -   queued successfully, the TDX guest can poll the status field in the
> -   shared-memory area to check whether the Quote generation is completed or
> -   not. When completed, the generated Quote is returned via the same buffer.
> +   from a TD Report, signed by a certified attestation key.  Userspace can
> +   get it from a TD-Quoting Enclave on the host.  Or, if the TDX module
> +   supports quoting, the ``KVM_TDX_GET_QUOTE`` command can generate a
> +   DICE-based Quote.  Parameters and return value are in the ``get_quote``
> +   field of the union.  The ``gpa`` field and ``size`` specify the guest
> +   physical address (without the shared bit set) and the size of a
> +   shared-memory buffer, in which the TDX guest passes a TD Report.  The
> +   ``ret`` field represents the return value of the GetQuote request.  When
> +   the request has been queued successfully, the TDX guest can poll the
> +   status field in the shared-memory area to check whether the Quote
> +   generation is completed or not.  When completed, the generated Quote is
> +   returned via the same buffer.
>   
>    * ``TDVMCALL_GET_TD_VM_CALL_INFO``: the guest has requested the support
>      status of TDVMCALLs.  The output values for the given leaf should be
> diff --git a/Documentation/virt/kvm/x86/intel-tdx.rst b/Documentation/virt/kvm/x86/intel-tdx.rst
> index d8d9409120e61..1bd95f6df49d6 100644
> --- a/Documentation/virt/kvm/x86/intel-tdx.rst
> +++ b/Documentation/virt/kvm/x86/intel-tdx.rst
> @@ -38,6 +38,7 @@ ioctl with TDX specific sub-ioctl() commands.
>             KVM_TDX_INIT_MEM_REGION,
>             KVM_TDX_FINALIZE_VM,
>             KVM_TDX_GET_CPUID,
> +          KVM_TDX_GET_QUOTE,
>   
>             KVM_TDX_CMD_NR_MAX,
>     };
> @@ -92,7 +93,12 @@ to be configured to the TDX guest.
>           __u64 kernel_tdvmcallinfo_1_r12;
>           __u64 user_tdvmcallinfo_1_r12;
>   
> -        __u64 reserved[250];
> +        /* Maximum size of a Quote for KVM_TDX_GET_QUOTE, or 0 if quoting isn't
> +         * available
> +         */
> +        __u64 quote_max_size;
> +
> +        __u64 reserved[249];
>   
>           /* Configurable CPUID bits for userspace */
>           struct kvm_cpuid2 cpuid;
> @@ -197,6 +203,45 @@ Complete measurement of the initial TD contents and mark it ready to run.
>   - hw_error: must be 0
>   
>   
> +KVM_TDX_GET_QUOTE
> +-----------------
> +:Type: vm ioctl
> +:Returns: 0 on success, <0 on error
> +
> +Generate a DICE-based Quote from a TD Report.  @report_uaddr points to the
> +TD Report, and @report_size is its size.  @quote_buf_uaddr points to the
> +buffer for the Quote, and @quote_buf_size is its size.  On success, KVM
> +writes the Quote to the buffer, and the size of the Quote to @quote_size.
> +This needs to be called after KVM_TDX_FINALIZE_VM succeeds.
> +
> +@report_uaddr and @quote_buf_uaddr must be page-aligned, and @report_size
> +must not exceed the size of a page.  @quote_buf_size must be at least the
> +quote_max_size reported by KVM_TDX_CAPABILITIES.

Instead of having this "wall of text" why not create a 1 sentence 
documentation per line :

@report_uaddr - pointer to TD report. Must be Page Aligned
@report_size - size of report. >= quote_max_size as reported by 
KVM_TDX_CAPABILITIES
@quote_buf_uaddr - quote buffer. Must be Page Aligned

> +
> +When TDs are oversubscribed, i.e. when there are more TDs than logical
> +CPUs, KVM returns -EBUSY if there are as many Quote requests in progress
> +as logical CPUs, and userspace can retry later.  KVM never returns -EBUSY
> +when TDs aren't oversubscribed.
> +
> +- id: KVM_TDX_GET_QUOTE
> +- flags: must be 0
> +- data: pointer to struct kvm_tdx_get_quote (in/out)
> +- hw_error: must be 0 (out)
> +
> +::
> +
> +  struct kvm_tdx_get_quote {
> +          __u64 report_uaddr;
> +          __u64 report_size;
> +
> +          __u64 quote_buf_uaddr;
> +          __u64 quote_buf_size;
> +          __u64 quote_size;
> +
> +          __u64 reserved[27];
> +  };
> +
> +
>   KVM_TDX_GET_CPUID
>   -----------------
>   :Type: vcpu ioctl

