Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416071;
	b=qe1EtwrncLXzf89upyPsD+OtOsTQm9F+hmkpQeemV5qQJ6zjY+FZv7Wy6R8pszY4ZfJA
	 kCnRp5zULdNZ7W6uJQib+lZ70BRMVBqIZ7APWN3Ve4qsIRkSVnYLl/mUXGF5LdoQm/8u6
	 R66Byy8qXY3IJAkjpmzhYsB3DbeSh7T0nH4pTcBxrOfcIgn4XkRSHHqUkrvgyRS2Jf9js
	 Ydjp2kVdPxDEQixPxJxiCLZU+PGB3sOcZMoR5OoIOhNEq/Q3WdvJDqkfbWnTd5k0t1Nwj
	 Pux0vKv3uyISIR1pYPSSHmPsLFW4ez7LHcx2X2AK/0rO+wUWXFqLGfODQpUaIGcg8Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416071;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=McJfRXjuG9DsHK2nh2kO8M/vDSb6YQtz1cmDXn+m55Q=;
	b=PH4aSvjD1cjOlVvygu4TParoCwahk6oUSRNP9FLpaKV4EzBssRD3hqEfLuvc9YCT7w+i
	 VxJ8pAlS52/FGed0iZOJgI4P1+wPPqgHS+vTnYjb1f4ftAsfk2ArkP8hftkCQv2cyCYE6
	 MkS8rK/aPRCp1b5f9t1i5kIiDgWR+aO3Lugi1Jr0WWeV57abcxLLj8xyM1KrJzejE/jRi
	 9NX49YZ5KUEf15hsvBzxyo7xINWhOn1t3P7qyiVrLsW29DXdU0knbOoMvuljUb2gjFv5O
	 /QI88vpAPEFCOJyq2Jo3eMZ4KECYDq+nJvzEbadiDyV1ZW281sNoeTJqgo9fNLEbvQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M0gN7rEp;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=P3fXH2us;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3278D606A31F
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 10:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3278D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M0gN7rEp;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=P3fXH2us
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797416070;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=McJfRXjuG9DsHK2nh2kO8M/vDSb6YQtz1cmDXn+m55Q=;
	b=M0gN7rEpZG6s+TQ0cw5C32lYiKbZ6BBljK5Oz20TAMKm9G4MIqsOazLBeqF+vsFC5a0aRs
	O6CSMs5SzCF8JqJJhPR3bMGy8EL1lLp8f6rT0vtxGKDX/LOfHqqqBD2CIXFKfZw4XG/xXK
	iyFtKQo9foVMWnY0q77o4FxvNHRk9l4=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-287-jJbJ6XhaNF2P2JE2ZkI6Jw-1; Wed, 16 Dec 2026 10:14:28 +0000
X-MC-Unique: jJbJ6XhaNF2P2JE2ZkI6Jw-1
X-Mimecast-MFC-AGG-ID: jJbJ6XhaNF2P2JE2ZkI6Jw_1797416067
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bc23a9d3ddso16714305e9.1
        for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 02:14:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797416067; x=1798020867; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=McJfRXjuG9DsHK2nh2kO8M/vDSb6YQtz1cmDXn+m55Q=;
        b=P3fXH2us8wrjZxeUoHTBErP0zdErQYfWz7x2AnzKi0DSb1tfX1Gx9B0c6EcVkz7arM
         Sxb7hb0faN62pMRGZQTNvLozxgrG00cLUhN2Dw4A+vfPESP2Y9mOJrWN95BiYzZUA2VQ
         uxllUM/TkddAI6TOjhYowawpnXQ3w0lFaD7D3FkwARgVUjUP4BwdJSjlKVOwQ+FBChvs
         OFmkc0z4huZSetKPSkpQfpqZGh7lmdXbXMMDbip9h98u2Tew/0QN0oiEmQWmhfJbH4lJ
         VLZ3NQNoLZMJokxlxvwTE1e3o7qJQfDGuNaAR/cQBDbqI0QvjHKjvUo1eTVgQJpfnPay
         AgPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416067; x=1798020867;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=McJfRXjuG9DsHK2nh2kO8M/vDSb6YQtz1cmDXn+m55Q=;
        b=xp6moB6Hvr39prSifVA1aQD9sW2xNWTFt8hQVe5EkyVQan08LkkGEl6KOpqa9M0Yod
         /8v12037tfUsZCJS2hhqAcKI6MtnT5dC6dwLvc/YuSdA69tgHu79MdbOgxeUNZycazhw
         RVVY/A586ctpgb9WRGufolf6LW4kwjPFf76g0wky7YRJvRI2iNQolTgpsqsHxy9FLmbz
         JCKFEQ3aCYwW+Zn80JJ36V01959G2HjvxhF2mJwDJy80Ws4DB7OSa9I7MdExrUB+t/4h
         OL6oPeRgIHUTTu4sTnWqkk00IaUNXpTzMsXf5Mby37yNNuTXH0cc820HNSOTyGEBXGX7
         RpSg==
X-Forwarded-Encrypted: i=1; AL+hErFvrvWvwivnDAbm0mRiKUu/p0ScgTA/DjzJ8GSSaZVlX/Y9Ob5IPQbgcSXE0yK6fnn467g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvtZ8XQ/1zs31YDp0HSXsQA2e3bwPaMM/ImtXDpq6SanWh+ddZ
	8CVqORduLOv4u0eLSLTrGFVuhn5xhtzWyra2+RC/HptsjgkAfEQfxtnKGfMZH/dCAEWXqz3h7H+
	lUrcoijqKQBHACzA338AY2UgA9gX4Vp0o7luyEYl+u7TA/il8Nh0tfw==
X-Gm-Gg: AZFdTZcWIlPyPMaEnRvB999Zsdse3ivtPVXPsToYcM9yTjtjqV9VTI85ZJJRlSG5hhJ
	7o+nyTl0A94HkcQKAkeGgEH/Qf2p2ZC6jDKtZ26fTwx8NTDJP3CR211AiIxK+KfgwasHbgS9Z1e
	agK6/TA4AZGj9KQQSFvn8gpBEQTrAi+6HP1Rv5drpZAjSWApuoDuHbG7uDY/Gru7sb37GqRiZ6c
	8SJU+e0ab8I0+5omlZXAe4RQo9yQdbcsy3wQskL+Tu1cfWaNrzDjwhExEYPwJoI/efuRGGZDJVo
	LlSE4aiQJ9JyOOcO3eQ9XtJ7H0u7BFsff702M4fVG4HqJZ8RC1zJbmqiRAsYt5h2X520JJIYzl0
	o+DsTUI5fhqT8Vyk9hNt/fTa4ABubZOxuuteJIyPNMrp/LEDkyx7ySkns0iGt0QfZkGSn6iEdtU
	j8at31e8r1Z6iKviAycheAFDS6O20=
X-Received: by 2002:a05:600c:348a:b0:4bb:5de1:e90f with SMTP id 5b1f17b1804b1-4bd936c96efmr33799675e9.31.1797416067194;
        Wed, 16 Dec 2026 02:14:27 -0800 (PST)
X-Received: by 2002:a05:600c:348a:b0:4bb:5de1:e90f with SMTP id 5b1f17b1804b1-4bd936c96efmr33799075e9.31.1797416066864;
        Wed, 16 Dec 2026 02:14:26 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9? ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm128736875e9.0.2026.12.16.02.14.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:14:25 -0800 (PST)
Message-ID: <c35aaf8b-fa97-4bcd-abc8-0ab5278550d9@redhat.com>
Date: Wed, 16 Dec 2026 11:14:24 +0100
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
Subject: Re: [RFC PATCH v5 07/21] target/arm/kvm: handle writeback to
 DCZID_EL0
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-8-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-8-khushit.shah@nutanix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/8/26 4:39 PM, Khushit Shah wrote:
> As DCZID_EL0 is not exposed by KVM, check values set by named CPU models
> (or users) with the host value of the register. KVM does not trap this
> register and the guest reads the host value. Hence, do not allow setting
> any other value to the register.
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
Reviewed-by: Eric Auger <eric.auger@redhat.com>

> ---
>  target/arm/kvm.c | 15 +++++++++++++++
>  1 file changed, 15 insertions(+)
> 
> diff --git a/target/arm/kvm.c b/target/arm/kvm.c
> index 2253e7cc09..d908a14967 100644
> --- a/target/arm/kvm.c
> +++ b/target/arm/kvm.c
> @@ -1316,6 +1316,21 @@ kvm_arm_set_idreg_field(ARMCPU *cpu, ARM64SysRegField *field,
>  
>      reg = &arm64_id_regs[index];
>  
> +    if (index == DCZID_EL0_IDX) {
> +        /* Not exposed by KVM; compare with the host value */
> +        asm volatile("mrs %0, DCZID_EL0" : "=r" (current));
> +        currentfv = extract64(current, lower, length);
> +        if (currentfv != newfv) {
> +            error_setg(errp,
> +                "ID register field %s.%s: fail to apply new value=0x%"
> +                PRIx64" (current is 0x%"PRIx64")",
> +                reg->name, field->name, newfv, currentfv);
> +            return -1;
> +        }
> +        *appliedfv = currentfv;
> +        return 0;
> +    }
> +
>      kvm_idx = idregs_sysreg_to_kvm_reg(id_register_sysreg[index]);
>  
>      ret = read_sys_reg64(fd, &current, kvm_idx);

