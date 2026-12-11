Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985079;
	b=GSynfwp8DNcoWiGublaYXyrjlynDKN4nVlh9092a/9bngnDvC3xZ72n5uFctZQ0VOHy4
	 a/QRQV7sTD/3/WZ6g3eaOd4r1g688yrsH3DxpFBdORJeWmx1E5n5G46wEBJeDG+ZAcMFk
	 B0OcgcVjw0kHLNRaryI1vrs0Ozqdh8/8ElyinFmzEJ+9eiGPCWawfarCWLSQu7HDHZm8X
	 XGNyhBLMUPRTd2lKp8gTy7Z1/4q/8YPdNOL7y91NkgiF8JMJnjvKKIjh1IwB4JZvHY1Rb
	 yPhdsiCJE37jGcW9DxpQqwyOR2jG1wXyKKE4ToUEQZ0JcHYkhN08v+wAaoVmQQPWpSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985079;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rYtjrsy/1AuVNdc0XK8NBvoX8wJPlRA0R1/RTJTZRBo=;
	b=x4O52tWr1Jncgs0WFSwhomFkDDVJuvrIDgNmdpwsP32dlpF9XGuU3IsKK86xHc/bj1Ve
	 6ry0CD07K8Y8rYeRcXs/LODn5JRI318SoIBy4izhIDd5N9bpGLeHbJTXRVSm+OUHUUpQm
	 kXLtnY4hW4gb5VFx6xvsOHPw7rYJ4a1Bzz5zWW/PK/TW73uyZJz7NK9DHkSOvI5E+QZqK
	 4CViU2xP1NqrF7QOXB3uOQLfVEUOoVc6MCxIZAx3jlCA8EMSEsF2z4JejLm7GAgkuKANc
	 tve0TMH7MiTA2Ety8+rumdEi5HkFPOehrfCk/PJzWHli67bxBbHOt3OF19vnXojS/2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ThzQXXoI;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZCyKHtGk;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C367606A31D
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 10:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C367606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ThzQXXoI;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZCyKHtGk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796985077;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rYtjrsy/1AuVNdc0XK8NBvoX8wJPlRA0R1/RTJTZRBo=;
	b=ThzQXXoI2eSTFMEOC5phzHWMIA7VMO97E+jlIG0MD3DRcdCumnC51L9Qn35HU3RZ3RErCb
	LVJBwSeejIwAr2k8iHbd57s4EMyCQsWWy6RCf+a5qtX5hNC2q4b77QzdvuA64VhMNr6ODf
	cbbVoD+YiRSaD3PLofbZduTU6zBmabM=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-493-udErvFcqOBy_Ec8HhVPNYA-1; Fri, 11 Dec 2026 10:31:15 +0000
X-MC-Unique: udErvFcqOBy_Ec8HhVPNYA-1
X-Mimecast-MFC-AGG-ID: udErvFcqOBy_Ec8HhVPNYA_1796985075
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4e3359d4d4eso507965f8f.2
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 02:31:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796985075; x=1797589875; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rYtjrsy/1AuVNdc0XK8NBvoX8wJPlRA0R1/RTJTZRBo=;
        b=ZCyKHtGkV3ie6SFASyadaNqdcSfu9sfsQuWO9JHNMC9Qqok9sabj0QbfCqjc0eW3Dt
         /415SOgAp/orFuN8aFBWZnjP5uMAXT+EvMV1y9cquKxm1qgZn1t49zrUqm5Ov3jODIH4
         eobZFaQWymszagFgm3p5Qv4Fh1vrHLfHnKAHsMdamV22vNiJTfoWuM8A2Hrbk763vbrI
         7xp1ImX7m3IUDV5CgulhkF5HIfD40Q8Jv14//luZ+TT2AxDXPQ1KDCrq+GBHI8aDHsSI
         oZ7vQ+RYedqz70VBVuICvSGZgkN0T/XIRv95sPfKwxG+Rk1cmrBOmMBvr0wZPJIsJGAp
         wInQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985075; x=1797589875;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rYtjrsy/1AuVNdc0XK8NBvoX8wJPlRA0R1/RTJTZRBo=;
        b=ZhYKdoYfJ4hv85V4UWKmwNV63B6g5skD1FvWcZuWSZ4HExmlXA+6wSxeXgFjE0J7Gp
         G4++PozVscsFfvkAkjIdUz8gZxXMPF6hO5VI/UH2wDOBg9h5TosZF2NED5lF7/okzfvv
         u36f3X/KdaG6wBWX2NfsHHEjF+Yu9Iqpjm+IeITj1lvkjExlVm3CayYiNJ6PTrgamkb3
         Sapn4SXXfRmT4UE5EBD6FlolxB4hbB92roBpYf1mZWbJESDyD+UiPVWs/HqxbjWyRKkp
         ycFEe5SeZGbwdz9zZoQipPT3oPVZpnQejZQaPCGbMd9fq0g7fpuBvZVp6YCGX19+REyz
         8YBQ==
X-Forwarded-Encrypted: i=1; AL+hErGCdRXPKI6p2BcLtoK8vMjtSxBGi2zs815QZCFnHIfGaBeyN1ULV8S1ArctLtsSGB4G79U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCwKlBEhNtBGct9VDdx7Yetoazh1zeQKaCCOss7GFr6VqS5wVp
	P/0M8MFZ+wWcGmrcFMmqDbPIZeWS7xj7VqBFi5W543Fs+rvWQTvTUDaxPSXzFKGb+lBTZtXgUmE
	4fNH1qvQTclZc4EJPirZ6/tYYfgcIoohDsLqulHtNjA3kzHpFN63eqQ==
X-Gm-Gg: AZFdTZf0JDE5qhv3n+QZqn4xopP2tT/VtwECeHMJb5VCfTrjwaEsdE1UqoBTClPkWoZ
	yv8qX8GkRrUK+qllIlLnVd/DNm80otQZhd9zketOr8w/TP8WvUc1MZqYFBHz3c6mmL6SofD0gyU
	OUz4k+A3EhcMc5ZgtExyR4hObhzkMKN4dN+rBW6KYROy2h8e9XU7naJR6UGIGmfSlF4AcwUo1RI
	ixaxtbjrnpFAfG1j+lYvYAHjLc2W5EiSJBSTv4lFNR3uCSCs7oo4jQ47+/9V63hWvX0CKM0X2su
	T9ilfV8l0lg4fhHjx8N2P7piLfT/6gNCMofA6rPeFU8R8c4u7JeoWLx9K494mXNs3RtoDiEncbN
	4sJTBM+b5aOevue5uU1cSgDOjageOn8SHATyLP4llj8/W/ZuXG9mGYlSn8LQ5Ou/W01b2XnR5dP
	Xz7ba75e5m70yZT2iP
X-Received: by 2002:a5d:54d1:0:b0:4a6:b87:d7a1 with SMTP id ffacd0b85a97d-4e33f9d2c7fmr2589563f8f.49.1796985074585;
        Fri, 11 Dec 2026 02:31:14 -0800 (PST)
X-Received: by 2002:a5d:54d1:0:b0:4a6:b87:d7a1 with SMTP id ffacd0b85a97d-4e33f9d2c7fmr2589521f8f.49.1796985074080;
        Fri, 11 Dec 2026 02:31:14 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9? ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b7315sm4445005f8f.52.2026.12.11.02.31.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:31:13 -0800 (PST)
Message-ID: <5fc34683-8557-45bc-b006-7ae679e091f2@redhat.com>
Date: Fri, 11 Dec 2026 11:31:11 +0100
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
Subject: Re: [RFC PATCH v5 03/21] target/arm/kvm: read all ID registers from
 KVM
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-4-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-4-khushit.shah@nutanix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Khushit,

On 12/8/26 4:39 PM, Khushit Shah wrote:
> Try to read all ID registers from KVM.
> 
> This exposes a more complete host feature view to named CPU models
> and the management stack. For migration, both writable and non-writable
> ID registers must match.
> 
> Around 5 registers in arm_id_regs[] need special case handling while
> reading as they are not part of KVM's sys_reg_desc[], these are:
> 
> - DCZID_EL0: No fine-grained trap exists, hence not tracked by KVM.
>   It is EL0-readable, so read it directly with MRS.
> 
> - SMIDR_EL1: KVM does not currently support SME, so skip it.
> 
> - GMID_EL1: not in KVM's sys_reg_descs[] and, being an EL1 register,
>   cannot be read from userspace either. The guest reads the raw host
>   value; this is a genuine miss when MTE is enabled.
> 
> - CCSIDRx_EL1: DEMUX registers and should not be read by GET_ONE_REG
>   ioctl.
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> -----------
> Note: Maybe DCZID_EL0/GMID_EL1/SMIDR_EL1 should just properly
> be exposed by KVM through GET_ONE_REG.
> ---
>  target/arm/kvm.c | 54 +++++++++++++++++++++++++++++++++++++++---------
>  1 file changed, 44 insertions(+), 10 deletions(-)
> 
> diff --git a/target/arm/kvm.c b/target/arm/kvm.c
> index bcabf31bb3..2253e7cc09 100644
> --- a/target/arm/kvm.c
> +++ b/target/arm/kvm.c
> @@ -340,11 +340,9 @@ static int kvm_feature_idx_to_idregs_idx(int kidx)
>  }
>  
>  /*
> - * sync_vcpu_idregs_from_kvm: Read all writable ID register values
> + * sync_vcpu_idregs_from_kvm: Read all ID register values
>   * from KVM vcpu and populate @vcpu->isar.idregs[] with those values
>   *
> - * Need to be called once the writable mask has been populated
> - *
>   * @cpu: vcpu
>   */
>  static int sync_vcpu_idregs_from_kvm(ARMCPU *cpu)
> @@ -357,17 +355,53 @@ static int sync_vcpu_idregs_from_kvm(ARMCPU *cpu)
>          uint64_t *reg;
>          int ret;
>  
> -        if (!sysregdesc->writable_mask) {
> +        reg = &cpu->isar.idregs[i];
> +
> +        /* Skip DEMUX regs indices */
> +        if (sysregdesc->name == NULL) {
>              continue;
>          }
> +        /*
> +         * Very few registers are not actually readable through KVM with
[1]> +         * this GET_ONE_REG ioctl.
nit: no \n> +         * We need to special case them for now.
> +         */
> +        if (sysregdesc->index == DCZID_EL0_IDX) {
> +            /*
> +             * host-passthrough but not exposed with KVM_GET_ONE_REG
you may avoid repeating here and below "not exposed with KVM_GET_ONE_REG" because you already
explained that in [1]> +             * read it directly from hardware.
would suggest "read it directly from EL0 bypassing KVM?"> +             */
> +            asm volatile("mrs %0, DCZID_EL0" : "=r" (*reg));
> +            continue;
> +        } else if (sysregdesc->index == GMID_EL1_IDX) {
> +            /*
> +             * host-passthrough, but not exposed with KVM_GET_ONE_REG
> +             * only matters when MTE is enabled, but this is a clear miss
> +             * as QEMU cannot read this directly.
add a TODO at kernel level
BS[3:0] ie GM/MTE granule block size cannot be checked against named vcpu model
shall you prevent named vcpu model from running with MTE?> +             */
> +            continue;
> +        } else if (sysregdesc->index == SMIDR_EL1_IDX) {
> +            /*
> +             * RES0 for the guest as KVM does not support SME;
> +             */
> +            continue;
> +        } else if (sysregdesc->index == CCSIDR_EL1_IDX ||
> +                   sysregdesc->index == CCSIDR2_EL1_IDX) {
> +            /* DEMUX regs; cannot read through KVM_GET_ONE_REG */
but why can't you do use the same implementation as get_host_cpu_reg_demux()?> +            continue;
> +        } else {
> +            ret = read_sys_reg64(fd, reg, idregs_sysreg_to_kvm_reg(sysreg));
> +            if (ret) {
> +                if (errno == ENOENT) {
> +                    warn_report("%s register not readable through KVM", sysregdesc->name);
> +                    continue;
> +                }
>  
> -        reg = &cpu->isar.idregs[i];
> -        ret = read_sys_reg64(fd, reg, idregs_sysreg_to_kvm_reg(sysreg));
> -        if (ret) {
> -            error_report("%s error reading value of host %s register (%m)",
> -                         __func__, sysregdesc->name);
> +                error_report("%s error reading value of host %s register (%m)",
> +                            __func__, sysregdesc->name);
>  
> -            return ret;
> +                return ret;
> +            }
>          }
>          trace_get_host_cpu_idregs(sysregdesc->name, *reg);
>      }
Thanks

Eric
