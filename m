Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.130.129.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805032;
	b=v52GJ8z1u3ivMZhZ/kXjIRJrsJQ0+Gwpd055Vu7Yv8gPsoy+TWZkBXDoHQaukqyerVeV
	 IKzpuS1b+1mUmcOHVssnRKPjq4x4NTMYgGmA1mrexm8qvTzdqqHdNfsC5qd+OnbJFt2iL
	 gfdHRUDEnCFMZ3rW86XK67DHIYoDvVFTeUfcZaKfG4ExV7gbyC1s76D5c5XooPgHLIgoN
	 vf6FvIWv7VtXZCvoFD1NB6JzJ36UnplSd7Qm7cyzGgFoz5sZgOwXNXCr3oZCDt2hXPBZ6
	 dYtrYtm7PMZTGzWm1qSSuV/y8QxSDqE0QIj8mKjsOcdhRuJ9J3yGlle2pD7Qk7zkdKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805032;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Content-Type;
	bh=jpK8EqIKLz7lclcAg3Drw7e49TE935u/D7/ZkQetw4I=;
	b=CdFm9LhtfFOR9OBkuhevC0bLgCFpeDvw3SBhccUJVCx8/ueydCDAJRNWMvZA/NgNM3kU
	 syO09t0PHvHABF60ke01YHa0AqUPIKJk6FecW/893q5duYHhhgmklYVkw5JV2bbn9ZN4y
	 FMPpJUoUQleBs5k6f4nAY3r9cK+DnI5R7Osmc8LdyPNvtEhldi+yrruAeCZsNeb5SGpay
	 Q+bHZdfj0mV8t51SQtd5FkQh/E4AaExP1JaXTiF1VGsaaw2SAmOo5o74q0rEdQ3gb5zG1
	 tZzEmF7PVZ22nUAAbgDOpVkyWCyIHfVD2KHSyTdBOqFot+73LukFY48cuxfM7gvBxUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pond.sub.org;
	spf=pass smtp.mailfrom=pond.sub.org;
	dkim=pass header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=oeNVJOd0;
	arc=none smtp.remote-ip=94.130.129.15
Received: from oxygen.pond.sub.org (oxygen.pond.sub.org [94.130.129.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78626606A31D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 08:30:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78626606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pond.sub.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pond.sub.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=oeNVJOd0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
	t=1796805009; bh=chk470hy2q+ZM3mbEM3bMCEPpR7izV9+OA0Ze2lu8tQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=oeNVJOd0PWZABALMt720FPN2pMeR0C0Bzo6SV9tg4auUe5qSfAmHD5qWyFDhzMctV
	 q3NomXFuciCTwaVdB66CXLE9FTokang+l+xHOhrTOH/9YrwbN6omMca7DYx5AiEj++
	 LH8FefAzqyv732vZ28lQhAvXNbV7KyYAff/z8odA=
Received: from blackfin.pond.sub.org (p200300d36f05b900e5f885c0cd39d8e9.dip0.t-ipconnect.de [IPv6:2003:d3:6f05:b900:e5f8:85c0:cd39:d8e9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by oxygen.pond.sub.org (Postfix) with ESMTPSA id A9A1720E99;
	Wed, 09 Dec 2026 09:30:08 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
	id 89E8A21E6A04; Wed, 09 Dec 2026 09:30:22 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Khushit Shah <khushit.shah@nutanix.com>
Cc: qemu-devel@nongnu.org,  qemu-arm@nongnu.org,  peter.maydell@linaro.org,
  eric.auger@redhat.com,  eric.auger.pro@gmail.com,
  richard.henderson@linaro.org,  pbonzini@redhat.com,
  philmd@oss.qualcomm.com,  armbru@redhat.com,  eblake@redhat.com,
  zhao1.liu@intel.com,  cohuck@redhat.com,  skolothumtho@nvidia.com,
  mbawa@redhat.com,  shaju.abraham@nutanix.com,  jsnow@redhat.com,
  crosa@redhat.com,  kvm@vger.kernel.org
Subject: Re: [RFC PATCH v5 05/21] target/arm: let SYSREG_ props drive KVM
 vCPU init features
In-Reply-To: <20261208153936.1773531-6-khushit.shah@nutanix.com> (Khushit
	Shah's message of "Tue, 8 Dec 2026 15:39:20 +0000")
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
	<20261208153936.1773531-6-khushit.shah@nutanix.com>
Date: Wed, 09 Dec 2026 09:30:22 +0100
Message-ID: <87cxraonz5.fsf@pond.sub.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Khushit Shah <khushit.shah@nutanix.com> writes:

> Legacy CPU properties such as pmu, pauth and sve determine which
> feature flags QEMU passes to KVM_ARM_VCPU_INIT. These features are
> enabled in KVM through those init flags, and currently SYSREG_ props
> are only applied to KVM after the vCPU has been created, so they cannot
> affect these flags.
>
> This is an effort in generalizing SYSREG_ infra as that seems to be the
> future while also helping named CPU models as they struggle with these
> kinds of fields as they really do need to provide a field value and not
> coarse-grained legacy property state.
>
> To achieve this, before the aarch64 CPU features are finalized, peek
> into the set SYSREG_ props and sync legacy property state to them.
> Hence, if set, SYSREG_ props will take precedence over the legacy props.
>
> Note, that this is only for -cpu properties and not -machine properties
> (mte, virtualization). Legacy machine properties are still
> authoritative and conflicting SYSREG_ values are rejected in that case.
>
> Examples with KVM and -cpu host:
>   pmu=on/off,pauth=on/off,sve=on/off
>     -> works same as before
>
>   pmu=off,SYSREG_ID_AA64DFR0_EL1_PMUVer=1
>     -> PMU is enabled
>
>   SYSREG_ID_AA64ISAR1_EL1_APA=0,SYSREG_ID_AA64ISAR1_EL1_GPA=0
>     -> pauth is disabled, on a host implementing QARMA5
>
>   SYSREG_ID_AA64PFR0_EL1_SVE=0
>     -> SVE is disabled
>
> query-cpu-model-expansion now also sets SYSREG_ props before finalize
> for these SYSREG_ props to take effect.
>
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>

Does not link for me:

[7589/7591] Linking target tests/unit/test-multi-target
FAILED: [code=1] tests/unit/test-multi-target 
cc -m64 @tests/unit/test-multi-target.rsp
/usr/bin/ld: libstubs_arm.a.p/target_arm_cpu32-stubs.c.o: in function `aarch64_cpu_sme_finalize':
/work/armbru/qemu/bld/../target/arm/cpu32-stubs.c:8: multiple definition of `aarch64_cpu_sme_finalize'; libqemu-aarch64-softmmu.a.p/target_arm_cpu64.c.o:/work/armbru/qemu/bld/../target/arm/cpu64.c:352: first defined here
/usr/bin/ld: libstubs_arm.a.p/target_arm_cpu32-stubs.c.o: in function `aarch64_cpu_sve_finalize':
/work/armbru/qemu/bld/../target/arm/cpu32-stubs.c:13: multiple definition of `aarch64_cpu_sve_finalize'; libqemu-aarch64-softmmu.a.p/target_arm_cpu64.c.o:/work/armbru/qemu/bld/../target/arm/cpu64.c:75: first defined here
/usr/bin/ld: libstubs_arm.a.p/target_arm_cpu32-stubs.c.o: in function `aarch64_cpu_pauth_finalize':
/work/armbru/qemu/bld/../target/arm/cpu32-stubs.c:18: multiple definition of `aarch64_cpu_pauth_finalize'; libqemu-aarch64-softmmu.a.p/target_arm_cpu64.c.o:/work/armbru/qemu/bld/../target/arm/cpu64.c:568: first defined here
/usr/bin/ld: libstubs_arm.a.p/target_arm_cpu32-stubs.c.o: in function `aarch64_cpu_lpa2_finalize':
/work/armbru/qemu/bld/../target/arm/cpu32-stubs.c:23: multiple definition of `aarch64_cpu_lpa2_finalize'; libqemu-aarch64-softmmu.a.p/target_arm_cpu64.c.o:/work/armbru/qemu/bld/../target/arm/cpu64.c:693: first defined here
/usr/bin/ld: libstubs_arm.a.p/target_arm_cpu32-stubs.c.o: in function `aarch64_cpu_gdb_read_register':
/work/armbru/qemu/bld/../target/arm/cpu32-stubs.c:28: multiple definition of `aarch64_cpu_gdb_read_register'; libsystem_arm.a.p/target_arm_gdbstub64.c.o:/work/armbru/qemu/bld/../target/arm/gdbstub64.c:36: first defined here
/usr/bin/ld: libstubs_arm.a.p/target_arm_cpu32-stubs.c.o: in function `aarch64_cpu_gdb_write_register':
/work/armbru/qemu/bld/../target/arm/cpu32-stubs.c:33: multiple definition of `aarch64_cpu_gdb_write_register'; libsystem_arm.a.p/target_arm_gdbstub64.c.o:/work/armbru/qemu/bld/../target/arm/gdbstub64.c:58: first defined here
/usr/bin/ld: libstubs_arm.a.p/target_arm_cpu32-stubs.c.o: in function `aarch64_cpu_register_gdb_commands':
/work/armbru/qemu/bld/../target/arm/cpu32-stubs.c:39: multiple definition of `aarch64_cpu_register_gdb_commands'; libsystem_arm.a.p/target_arm_gdbstub64.c.o:/work/armbru/qemu/bld/../target/arm/gdbstub64.c:873: first defined here
/usr/bin/ld: libstubs_arm.a.p/target_arm_cpu32-stubs.c.o: in function `aarch64_cpu_register_gdb_regs_for_features':
/work/armbru/qemu/bld/../target/arm/cpu32-stubs.c:44: multiple definition of `aarch64_cpu_register_gdb_regs_for_features'; libsystem_arm.a.p/target_arm_gdbstub64.c.o:/work/armbru/qemu/bld/../target/arm/gdbstub64.c:886: first defined here
collect2: error: ld returned 1 exit status
