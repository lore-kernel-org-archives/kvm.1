Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114180;
	b=3NE4kilApQN+QIgWxGp7ghVzYWacWfJa0BRwoiUSe0K2UhUqDR439WPrJeVLbbecbeVx
	 ZHx4Q8+rLXZo0NbB3qOPInw2WbZXizd+3OZi1hJ3LTe1Og+2/uFgI2hXwxsJDfM5OkzDo
	 a+IBS84sOvIo1O1tPBaGkJCNlY3sRSUqFqam5x5FGpZSyZmOFochxnX0TQr9VpWB7UfoS
	 qb2S06+sG/f4wntOOrKZ89BEkLcRrZyqefAfzEOLce+otov2NecxsLFPlwZWKePmv8JVO
	 KFoE/NORaBXnO9s1NeOr1YA2XVlPUePOOog2FJbABl9VtdHnjgeeyY5b7UIHWDj2hDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114180;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/YARthLIpZ94dZ57Pbpn715KL5Lr1eq97T5BXuAcw3U=;
	b=MF4wJC0/oDvobpPBknvVvfI2qiw3YLg6pRp5JtLBbLZ7jahlMXXiX5cQ3puSGKomj5md
	 7FFbpLRgOWb3Gm8zih3QmHmxR6uBEq4vLg7QwA6akrEVrKT16Hvu8PpVcqpgSzU3hI33e
	 cuRz8frTyr+nVh/Ve1xdDvz/J/OShhCJxT2+MgsR1Llhvd42KXwaAJdgFaOjK+RThQ7iM
	 +yIP6c5h6WBM3okaxmJpjGS2LfsNl0539iauzOVAxmckd5euA3xGmHEJTk6Xh/gLiiAAL
	 mEC02G5T3hs0to46CT4s9s3tfcqEYfIsaO7lruiUzTu0cwrFGk06Io6yFdqvp+v182A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Q90RT3Nl;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=W5vIiz8D;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB32606A31A
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 12:09:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB32606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Q90RT3Nl;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=W5vIiz8D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798114178;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/YARthLIpZ94dZ57Pbpn715KL5Lr1eq97T5BXuAcw3U=;
	b=Q90RT3NlDFcGoVkkg8yFrlFCmR1OH3qnCFF6CSJsWnbxrByUZ2zJeYJxwLdWlqi9lINkxV
	s+Y4Yll3M1RZT4upCHOH+rw0KWGFZj0JBHMn4H6FW7gy/7TPeOxZntGoECFS+62sWodPPe
	6/N/aiJSAVq1Yd85eCzXlk9u8egKIRg=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-524-DKQtrTyZNf6ureAgxRpZRg-1; Thu, 24 Dec 2026 12:09:36 +0000
X-MC-Unique: DKQtrTyZNf6ureAgxRpZRg-1
X-Mimecast-MFC-AGG-ID: DKQtrTyZNf6ureAgxRpZRg_1798114175
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bd82aa052aso23459105e9.3
        for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 04:09:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798114175; x=1798718975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/YARthLIpZ94dZ57Pbpn715KL5Lr1eq97T5BXuAcw3U=;
        b=W5vIiz8DxtyoQm4vSsD3MJ3LIS4dJe5JWBtY4/vUp+Ty8oyWoPN43ZKrBcxPhypdGr
         Bgt20xOITP+dvMGetCK0lx1OiMpQxrfpWqXAGe/uOAqdM242Jdu9+GMcYlFVH+jhdV6K
         CILLFxUQag72/tJgj8/CV4T4ynwVOTHoyJ5QiA2Xza9Y9iv9Z4mdanX8bOweNjJ7MUCF
         hH7USz9jSwKcjfxHUmUP0F4b9amYCwiON+TO/IthhPJPRmCgEpG6BoVGlbowrsQbFbGj
         bCQnCd8AdMUhRL5NX+5tgwIBdcszt+6xubKPdJCNcyIPvoyMp/9IKG+/w1XFqBddpN16
         JNWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798114175; x=1798718975;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/YARthLIpZ94dZ57Pbpn715KL5Lr1eq97T5BXuAcw3U=;
        b=nYUom+hCHlresljl2FMG2WadndTipgZe0gq81pskB8OU52hxsdkU93DIWEm2/KLLZC
         9whesOtldwYyTCYm6COGos10D5MDEsHsghjbzig9uBfTEH5Iek3Fg8bqrpWKLu5iM5+7
         Nx4jYB8AW3cYtNElyjJ4BfAmSCU3wjEfU7h0hnfG3yu07D7VGrvBVu9pEX341Rw+PcLx
         ciDxlEKKp3lpJDZs0bErObVpulDusnPcAFLlLBeXDd4cZkdT1XC737q8IC127RPKX2Xp
         dFcfhxgz66OEVQZqVksMENIkYZrqkG2OX7TnydC944WQOJK/Jco0HUj93Q2u9mQwluCP
         Ygsg==
X-Forwarded-Encrypted: i=1; AL+hErEuEmufh2FfpFmwRin1YA/nkvLHdDR2vNBFeHREtmVsspXhZSL5JEY+FKOjHQwcd5BHkzU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1vNlA2+twMqfLkMF9wXkfG9399EbNyfac4GxZXlMC3FdoO5hQ
	KfOpQYf/Yrs1/bgvycxAxyuKhKVOb6b4XYc8UKgmgSU8uL/NL4poeS6PXvOQDHOZiQiTw58fiLB
	LCcVXXzxd9kbzms1F7CKTT/qVxZD5FKXZXgXpCgmedwrzLKoue7eoLg==
X-Gm-Gg: AZFdTZdB/N4RVH8VXFJ+JLJ/XUiH3EMhsO+nrXEVThhMOFSX8sGZ9YsyFNN5mm7cT0I
	7Bl+MIhwrCTFmYzlaTv5RTdGJIj+b7/h66gLzPAxhOrOE1ZgCx26eJ7xZEQ/uZxAziX9xioWpnD
	OO6ar7nbC2rJImNx3AhlSWaUZ/w3SEgDYbU5Q/2DkyfzM44jA6zS9T3OaR6e7AbiWdaylQZ/eir
	33/SFFiw98UF8YdgKWoXvTL1E3w/4BuQPwOygazCRd15bD6/yJRxMW54Vb0NqKMNFKF4mAAonDY
	97ocq8JfEXTysql4NKfbrmMlBjkDwQ4vZ/AFEsEVVKhWKD7DZ1WFbqyfEK24Szp3gCR36Jmy9AO
	3jKxHSY2PD/0EPV1maEVmeIRBUv2cF616clQgfxsDI6/8ogUlDIS8+n5X3irYpsqG7uLZUVp8i+
	egqZZtuVN1GY9paKo845VdhSq+yg==
X-Received: by 2002:a05:600c:c096:b0:4bd:a39f:2316 with SMTP id 5b1f17b1804b1-4bdcf8c0371mr128936745e9.12.1798114175099;
        Thu, 24 Dec 2026 04:09:35 -0800 (PST)
X-Received: by 2002:a05:600c:c096:b0:4bd:a39f:2316 with SMTP id 5b1f17b1804b1-4bdcf8c0371mr128936415e9.12.1798114174675;
        Thu, 24 Dec 2026 04:09:34 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9? ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm33630605f8f.12.2026.12.24.04.09.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 04:09:34 -0800 (PST)
Message-ID: <57d275a1-a62e-4c15-8ccd-be22bda4e7a7@redhat.com>
Date: Thu, 24 Dec 2026 13:09:32 +0100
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
Subject: Re: [RFC PATCH v5 19/21] qmp: add query-cpu-props-info command
To: Markus Armbruster <armbru@redhat.com>,
 Khushit Shah <khushit.shah@nutanix.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, peter.maydell@linaro.org,
 eric.auger@redhat.com, eric.auger.pro@gmail.com,
 richard.henderson@linaro.org, pbonzini@redhat.com, philmd@oss.qualcomm.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-20-khushit.shah@nutanix.com>
 <87o6atfgkj.fsf@pond.sub.org>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <87o6atfgkj.fsf@pond.sub.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/10/26 1:47 PM, Markus Armbruster wrote:
> Khushit Shah <khushit.shah@nutanix.com> writes:
> 
>> Introduce the 'query-cpu-props-info' QMP command. For each CPU model
>> property, it reports the type (boolean or number) and the set of values
>> supported under the active accelerator, host and machine state.
> 
> This is an introspection interface.  I'd like to understand how it
> relates to existing introspection interfaces like QAPI/QMP and QOM
> introspection.  Statement, not a question for you.  Questions are
> further down :)
> 
>> This helps the management stack to discover which values are supported
>> for a given CPU property. This is especially important for non-boolean
>> properties, where knowing that the host has value 'x' does not
>> inherently reveal the full range of valid values supported on the host.
>> For example, an Arm host with CTR_EL0.L1Ip=3 (PIPT) also allows 2
>> (VIPT) but a host with CTR_EL0.L1Ip=2 does not allow CTR_EL0.L1Ip=3
>> for a guest. Note that the returned values are per-property only, not
>> every valid combinations of the property values are supported. For
>> example, on x86, vmx=off and VMX sub-features like vmx-mbec=on is not a
>> valid combination, and on Arm, something like SVE=off and some SVE
>> related ZFR0 fields being non-zero is not valid.
> 
> To make sense of this, I had to refer back to the cover letter, which
> has example output for the new command:
> 
>         {
>             "name": "SYSREG_ID_AA64ISAR0_EL1_AES",
>             "supported-values": [
>                 { "min": 2, "max": 2 },
>                 { "min": 1, "max": 1 },
>                 { "min": 0, "max": 0 }
>             ],
>             "type": "number"
>         },
>         {
>             "name": "sve",
>             "supported-values": [ true, false ],
>             "type": "boolean"
>         }
> 
> Please consider repeating the example in the commit message or even the
> QAPI schema.
> 
> The example doesn't show the exact command invocation.  Peeking ahead, I
> see the command doesn't take arguments.  The commit message says it
> reports "for each CPU model property".  The QAPI schema doc comment is a
> bit more verbose:
> 
>     # Return information about the CPU model properties.  For each
>     # property it reports the values supported under the active
>     # accelerator, host and machine state.
>     #
>     # The supported values are relative to current CPU and machine state,
>     # changing CPU options or machine options will affect the supported
>     # values.
> 
> What is the "current CPU"?  QMP has no concept of a current CPU.  What
> if the machine has more than one?  What if it has different ones?  How
> would I get information on all of them?
> 
>> For numerical properties, the supported values are expressed as a list
>> of inclusive {min, max} ranges. For boolean properties, they are
>> represented as a list of true/false values.
> 
> Further up, you justified the command: "This helps the management stack
> to discover which values are supported for a given CPU property", and
> also clarified that supported means "supported under the active
> accelerator, host and machine state."
> 
> But then you wrote that "the returned values are per-property only, not
> every valid combinations of the property values are supported".  So, you
> can't actually discover which values *are* supported in the current
> state, but only which values *may be*.  Now, this may still satisfy the
> needs of management applications.  To be reasonably confident it does,
> we need to understand them.  Can you give me *concrete* use cases?
> 
> Once I understand the problem this command solves, I will review its
> QAPI schema.

I do agree with Markus on the fact we need an example of invocation. Logically this only applies to arm host model and named vcpu models.

I think you should also clearly output the info about whether a property is writable.

The command gives theoretical values a property can take given the host you are running on, without checking other properties which may forbid some of those values. So anyway this is an incomplete check. But still useful. The only reliable check is the cpu expansion where all the props are tried against the scratch vcpu, validated against qemu code and KVM code.

Thanks

Eric
> 
>> The command and its return types (CpuPropertyType, CpuPropertyInfo and
>> friends) are defined in qapi/machine.json rather than an Arm-specific
>> schema, since the concept applies to other targets (e.g. x86, RISC-V)
>> too. Targets that do not implement it return an error.
>> (The following commit implements the command for Arm KVM.)
>>
>> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> 

