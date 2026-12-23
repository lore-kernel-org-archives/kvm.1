Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032798;
	b=BrwtehTUYiDSs4qz0YvwllD8V2BII9YZ5f74nth2KfEqk+KepWlnQA1kJ0kL5WMPZnEm
	 FJ/Uip0+9wmX2lj75gMqYK3fPRPgfH4Sw/tVznq7g7ZK908NFZyNaBJyglCuj23ziUSU6
	 rFlXRssrHqyOKIPMSzzpOTxKXItgGqfyyoJAJ/Z0aeuqJ5I6HgSkAfUqjvpohUcVX6i5H
	 kNpjpr4+ihYyvPIqoKg8tYJGPSwngBarF2sYU8Qa63p6FJk5zRJGiW/TrJ9+2EI2hLg2J
	 eGgaNq7w6tdpZRtvIOhrUY8Suqa7NVQGsxfxPqPRYTONEIOp5C54xNlpkSVfQ17ssaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032798;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rezDNvaM3c70x9jUt+UmjxMVYybRnnMFgVMi1h8Do4o=;
	b=DVWNb5jOWEWW8rnrxbjrWD6SdOpZoIhUuHjVtYiR/FjWeKy8235pCr7EbDQY9j7askpY
	 TctpIjeFmgGu26tQ7eJ6fFyFw2Wo1U1jgbUTMgNjvnFu6iRuuYLy9Cq5adOxhoiUR3ESs
	 gUqgGFgC70TS3CD4C6Fqz0LJjR5lBuo9I/0e2fVTZJJE3T6XIR+RAwIybv8DtMKac6uk9
	 lNddaGyIazJYXkwUCE42Iorc6VSop0hLqp7aPimDTA+YxoMkk78Sai5hjYwt0v1R+AeYk
	 RJKt+xsRpYaIDk+iN2Ll309rPDacNowrUXvLKZh+5y0MDi9G22deAXK5MwahR/Ps3+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=S9Ktuoq2;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="HWo/Yde0";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB706606A31A
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 13:33:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB706606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=S9Ktuoq2;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HWo/Yde0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798032796;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rezDNvaM3c70x9jUt+UmjxMVYybRnnMFgVMi1h8Do4o=;
	b=S9Ktuoq2HZt6RF7R+eGg8IBdVdsM/J3f4dUe+Y2FqvW4RXn8xgI9+nkgjnPp4y/Sy3NHZN
	RFEFwjiLRDNTfwB+FUM1oUn4LTGVYREGuycwyrqUlH84Lagr1HOY6g4yJrXehBweYoKkRM
	Bh8BDbcHck23NDE1QqdkycfFQoqxNLI=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-613-g-vrv2V-MBih0InAEqpCRg-1; Wed, 23 Dec 2026 13:33:14 +0000
X-MC-Unique: g-vrv2V-MBih0InAEqpCRg-1
X-Mimecast-MFC-AGG-ID: g-vrv2V-MBih0InAEqpCRg_1798032794
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bdb698fa3dso15065755e9.3
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 05:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798032793; x=1798637593; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rezDNvaM3c70x9jUt+UmjxMVYybRnnMFgVMi1h8Do4o=;
        b=HWo/Yde0MKlrozSwlauyGxzxO4oiyoxVXXIckBiOv0IcQCt/soRl4TgSZAuC48aulk
         Fi/uizYKKNY4HmKu0sYfAzivAErLaTgDbv0jvl+bL9i8wqdHDmwe0U+M0dWTnYnlMz65
         f+1vVaChcjaL0QAD17iUykFu9JnsTsyQFTGY7nk7b1s4TX5beKFDGl3eGwiBV3u3tUW2
         HD0c+43wXEjmd0Aw5/Dt8TMgNuQ90e5XL5/q4U5jWQT+DR3oN4HM7uJY/Yzs9iX2O5UQ
         sa+X0sW6kxW95z5NCWK+INihpqGYC1SzzMeddgReMvt7irvVA24CKaI7mAcE/Z5MCAtz
         sJig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032793; x=1798637593;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rezDNvaM3c70x9jUt+UmjxMVYybRnnMFgVMi1h8Do4o=;
        b=ZqNh1xMfQSkZogSBGXnQm6kBo9UubWrHOYutYPDp8q/5JpRc0NAlHfc052J+CHek1M
         Bv40vWnO0Fx02HD+UPpwyQH6NQV3ZWYm07kkLM8FlYFPwWnC7h1hMeJP2CvkKKA6wcCt
         +rQ9H/wp3pczlfsZam9VIDr1dvJqH1euKmSIL4rM/HS83uVM7UHOonaNlwwD4IIXh4CC
         pP4KACE5gIJi4TQBrbvz9UMhYl8Zp6stlxzYyzyvQ4DLDRmwmx/jc1BbjiRuOoVDNZVh
         VCMhptlos99TvY3xmnloiF0XEYi/y6O19hx5XjU/mYKMP65Ps7KtKHQqNsYi5cbFDKf9
         wNXA==
X-Forwarded-Encrypted: i=1; AL+hErGP9RGBjnbdpQmWvcb1aJsbcx3ftzjILqY5paeooWSyFAa4zFS02shN2RtPxSedSKRiPyc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnt0Ry4ztSWJoF1jKaIy+50lBsXNdfwMdZW7Ao7KePcbT8fXD4
	MLLCxy32zdYzta5CATGXPNgyq5N/jUnZcDK/cENcGZRXFBs0Y2fg0vI1Qu8Zx1qvHsdwQIR9rDS
	wjlj+BvIZKaKqeeYpt0nfqhe7pP7CgyMGb7od34JjEoQhcgO/a7x8Zg==
X-Gm-Gg: AZFdTZdej2il/ODmf+M4t8Nsdu7dfMYvx/ZlQJ9sHAi7FZnnHU2iQC3SR5kvBt3WeKT
	szOLObFWpbC7qfcA5yoXl8Ipzc3fxYtkbD2YA1XZRlsf9XmIA8806rwh/IS3J2xwyNpfXrwH//9
	8l5dL5Xf3glc+hh+j58XMDc8s3GTrRR5RKpUDl/noOxj0FkOe9I5Qjkoj4NB/WdWyExs5+3hYMY
	TUiFD/B+xKjL68Bu1gwdl3XF7F7FdAFfCF6hQtRw3RIZeg1zCfqKRhPGIxSrYldAdgCFJ8buGUU
	xeTpM4nxnr3k+3O7C7MkbRLq7B9PxtGRsdTbHQ4a8LTmSS/d60DKmCKq2BfO0YgNxB4yAHCoHLU
	cxpg9jFg+03UoHvMq8YCHz2FpggEpU09mw4sGSmBP/2Lv7IrHeH+cYy0UuAzRitx+tsBIVi3rIF
	fUPZa1wnLnQkLLCLqU3iMQ3NknlA==
X-Received: by 2002:a05:600c:37cd:b0:4bd:d20f:7996 with SMTP id 5b1f17b1804b1-4bdd20f7c6cmr96352015e9.7.1798032793575;
        Wed, 23 Dec 2026 05:33:13 -0800 (PST)
X-Received: by 2002:a05:600c:37cd:b0:4bd:d20f:7996 with SMTP id 5b1f17b1804b1-4bdd20f7c6cmr96351465e9.7.1798032793118;
        Wed, 23 Dec 2026 05:33:13 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9? ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm14569681f8f.54.2026.12.23.05.33.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 05:33:12 -0800 (PST)
Message-ID: <b6b8a2cf-eaf8-4b56-aa50-eee2eb17505c@redhat.com>
Date: Wed, 23 Dec 2026 14:33:10 +0100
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
Subject: Re: [RFC PATCH v5 00/21] named CPU models on Arm64/KVM
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-1-khushit.shah@nutanix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Khushit, 

On 12/8/26 4:39 PM, Khushit Shah wrote:
> Hi All,
> 
> Here is v5 of the RFC for named CPU models on Arm64/KVM.
> 
> Based on Eric Auger's customizable host-model series:
> v11: https://lore.kernel.org/qemu-devel/20261203171020.2594683-1-eric.auger@redhat.com/
> 
> Previous v4: https://lore.kernel.org/qemu-devel/20260921123249.1708067-1-khushit.shah@nutanix.com/
> 
> branch: https://github.com/khushit-shah-nx/qemu/tree/rfc-v5
> 
> Background:
> =============================================================
> Currently QEMU only supports -cpu host/max for KVM on Arm64. This blocks
> live migration of VMs between hosts that differ in CPU features.
> 
> This RFC proposes hierarchical named models for Arm64 under KVM. A named
> model is a strict contract of the CPU features exposed to the guest, so
> the same model resolves to the same guest-visible ID registers on any
> capable host. Models can be customized further by overriding individual
> ID-register fields (e.g. SYSREG_ID_AA64ISAR0_EL1_SHA1=0).
Looks in a pretty good shape to me. What needs to be clarified is the mix of legacy composite options and SYSREG options. It is not crystal clear what is allowed in terms of combination and sometimes, the line is blurred between both. 

> 
> On top of the models, this series adds the QMP introspection support on
> Arm that the management layer already depends on for x86:
> `query-cpu-definitions` lists the models a host can run and reports
> blockers for the ones it cannot, `query-cpu-model-expansion` resolves a
> model to its full set of properties, and the new `query-cpu-props-info`
> reports the values the host supports for each property. The aim is feature
> parity with x86 so existing tooling can consume Arm named models with
> little change.
> 
> TL;DR examples:
> =============================================================
>   # Boot a named model
>   qemu-system-aarch64 -cpu grace-v1 -machine virt,accel=kvm ...
> 
>   # Named model with ID-register field override
>   qemu-system-aarch64 -cpu grace-v1,SYSREG_ID_AA64ISAR0_EL1_SHA1=0 ...
> 
>   # -cpu host with ID-register field override
>   qemu-system-aarch64 -cpu host,SYSREG_ID_AA64ISAR0_EL1_AES=1 ...
> 
>   # query-cpu-model-expansion
>         "model": {
>             "name": "graviton4-v1",
>             "props": {
>                 "SYSREG_ID_AA64ISAR0_EL1_AES": 2,
>                 "SYSREG_ID_AA64ISAR0_EL1_SHA1": 1,
>                 "SYSREG_ID_AA64ISAR0_EL1_SHA2": 2,
>                 "SYSREG_ID_AA64ISAR1_EL1_APA": 3,
>                 "SYSREG_ID_AA64PFR0_EL1_SVE": 1,
>                 "sve": true,
>                 "sve128": true,
>                 ...
>             }
>         }
> 
>   # query-cpu-definitions: blockers reporting
>         {
>             "name": "graviton4-v1",
>             "typename": "graviton4-v1-arm-cpu",
>             "unavailable-features": [
>                 "SYSREG_ID_AA64ISAR0_EL1_SM3",
>                 "SYSREG_ID_AA64ISAR0_EL1_SM4"
>             ],
>             "static": false,
>             "deprecated": false
>         }
> 
>   # new query-cpu-props-info: supported values per property
>         {
>             "name": "SYSREG_ID_AA64ISAR0_EL1_AES",
>             "supported-values": [
>                 { "min": 2, "max": 2 },
>                 { "min": 1, "max": 1 },
>                 { "min": 0, "max": 0 }
looks unexpected 

>             ],
>             "type": "number"
>         },
>         {
>             "name": "sve",
>             "supported-values": [ true, false ],
>             "type": "boolean"
>         }
> 
> Changes from v4 -> v5:
>     - Rebased on top of Eric's v11 (hashtable based SYSREG_ props)
>     - Added support for SYSREG_ props to drive vCPU init flags.
>     - Incorporated feedback of v10 review.
>     - Removed neoverse-v2-v2 model.
>     - QMP commands now respects machine options.
> 
> TODOs:
>     - Documentation and qtests.

potentially there are also functional tests:

tests/functional/x86_64/test_cpu_model_versions.py
> 
> Thanks,
> Khushit
> 
> Khushit Shah (21):
>   target/arm: expose SYSREG_ props for REVIDR_EL1 and AIDR_EL1
>   target/arm/kvm: enable writable implementation ID registers
>   target/arm/kvm: read all ID registers from KVM
>   target/arm: expose all ID register fields as properties
>   target/arm: let SYSREG_ props drive KVM vCPU init features
>   target/arm: skip creating SYSREG_ properties for few ID registers
>   target/arm/kvm: handle writeback to DCZID_EL0
>   target/arm: introduce named CPU model infrastructure
>   target/arm: fix SVE finalize for named CPU models
>   target/arm: disable PMU support for named CPU models
>   target/arm: add arm-v9.0-a-v1 named CPU model
>   target/arm: add neoverse-v2-v1 named CPU model
>   target/arm: add graviton4-v1 named CPU model
>   target/arm: add grace-v1 named CPU model
>   target/arm: fail named CPU models on unknown non-zero feature ID regs
>   target/arm/qmp: allow named CPU models on cpu-model-expansion
>   target/arm/kvm: compute host-supported values for ID register fields
>   target/arm: report 0 as supported for ID fields gated by vCPU init
>     flags
>   qmp: add query-cpu-props-info command
>   target/arm/qmp: implement query-cpu-props-info for KVM
>   target/arm/qmp: hook blockers in query-cpu-definitions
> 
>  hw/arm/virt.c                                 |   6 +
>  qapi/machine.json                             |  86 +++
>  .../update-aarch64-cpu-sysreg-properties.py   |   9 +
>  stubs/meson.build                             |   1 +
>  stubs/qmp-cpu-props-info.c                    |  12 +
>  target/arm/arm-qmp-cmds.c                     | 185 +++++-
>  target/arm/cpu-idregs.h.inc                   |   2 +
>  target/arm/cpu-models-stubs.c                 |  19 +
>  target/arm/cpu-models.c                       | 604 ++++++++++++++++++
>  target/arm/cpu-models.h                       |  40 ++
>  target/arm/cpu-sysregs.h                      |   2 +-
>  target/arm/cpu.c                              |  16 +
>  target/arm/cpu32-stubs.c                      |  10 +
>  target/arm/cpu64.c                            | 258 ++++++--
>  target/arm/internals.h                        |   4 +
>  target/arm/kvm-stub.c                         |  13 +
>  target/arm/kvm.c                              | 242 ++++++-
>  target/arm/kvm_arm.h                          |  41 ++
>  target/arm/meson.build                        |   2 +
>  tests/qtest/qmp-cmd-test.c                    |   1 +
>  20 files changed, 1473 insertions(+), 80 deletions(-)
>  create mode 100644 stubs/qmp-cpu-props-info.c
>  create mode 100644 target/arm/cpu-models-stubs.c
>  create mode 100644 target/arm/cpu-models.c
>  create mode 100644 target/arm/cpu-models.h
> 
Thanks

Eric
