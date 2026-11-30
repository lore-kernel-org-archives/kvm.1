Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048341;
	b=kKr2br4OdvCdK9vyq6jUILDXOWb5hwrAY3h6fpnIHjTpuEJSuLdecj8Lcydl3E9gcmg4
	 wp+E1B2blE2oDfltV62LSf0nGJYU07eCIiWKF5SyyXFWXKuZOhQTt4y77Djw06/EBPI/C
	 hrgp2Z0vmi81rkI/zP7Y/CGM+z8jwAWM965x+LV1Fs4iAql45/LIYYS5DH66JAQSPGxFS
	 5GLou3mU/2Ek7kPqrM5DrVvafNCdl3tPb6/CSfFgS6opuG7v2QUHo1EXt4wkZfKToBECw
	 mfObWkYkFe8NcL4Bk/ZVIz31eP3Z0zKj+OTFQT3khf+6u6T7HpaazzIcU/Y/y2s5rgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048341;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=7hs14Qq5pCR3z4WjC1vmjWVFUmPR1SwmgO0162MVSbc=;
	b=UxLc14NjjHifg68y42JBWxrM6DdZqWofAGRPL70QK9/+/KZwSTRnO0fiQ+jbISaijaXE
	 SXkGngpJfrl/WaMSa5iBCk3r0CjI4V1TXs4ISOiSKLl/qNWi3Hf2vJHXm+08tsXyJRtSZ
	 bQFbUo+XJgQQclO7pCe8YRt+J4zvUrD441rigtWvuG6Uj87ANdG+/AMa3swu2NVF4mYyW
	 P8ApRWcYjTfW0cd/+YxgiuiddnLpSHy6V7UAlO/GsNW27ddic2UkhOzQtoGhhVtCBVksh
	 qnvVBBaIUvI7c82W+HWpehVBcdScv+llMllixy4p1soJZmxVR+k8i1hIulzvf+0enDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=XeZiWvKg;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DA76F606A31C
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 14:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA76F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=XeZiWvKg
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DEE291595;
	Mon, 30 Nov 2026 06:18:56 -0800 (PST)
Received: from raptor (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 53FD93F7D8;
	Mon, 30 Nov 2026 06:18:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796048339; bh=NkoXfhZyQOKmS7f284PA33BaatZNbGFd3ItlY7HcFdU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=XeZiWvKgoHNnNBS4h086HhxTvYIY6cglphus3hyeGtH4wqbIlahjgdFrdZ4+IhyRV
	 Glj1Ez62nJ45lW+k4KO/Yt85r7AR2sdI2NQxeRmLeCjH5QWtBAdwtxx63iWXuRty1n
	 zuKPuWj8Ggjrd1Ft6XJeGFXm9I0oPvmz6eWXY994=
Date: Mon, 30 Nov 2026 14:18:55 +0000
From: Alexandru Elisei <alexandru.elisei@arm.com>
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org
Subject: Re: [PATCH kvm-unit-tests] run_tests: replace disabled_if with target
Message-ID: <aw2Fz-fSgPdr5_49@raptor>
References: <20261127112751.2510760-1-pbonzini@redhat.com>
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
In-Reply-To: <20261127112751.2510760-1-pbonzini@redhat.com>

Hi Paolo,

On Fri, Nov 27, 2026 at 12:27:51PM +0100, Paolo Bonzini wrote:
> All instances of disabled_if are used to prevent the test from running
> with kvmtool.  Make that explicit, just making target.

The plan with disabled_if was to use it to express more complex conditions, for
example, do not run the test if the vmm is kvmtool and efi is enabled.

No problem with replacing it with target, since that's the way it ended up being
used. If we find ourselves needed something more complex than target, we can
revisit the disabled_if test parameter, or find something else.

> 
> Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
> ---
>  arm/unittests.cfg       | 14 +++++++-------
>  docs/unittests.txt      | 16 +++++-----------
>  scripts/common.bash     | 12 ++++++------
>  scripts/runtime.bash    |  8 ++++----
>  scripts/s390x/func.bash |  5 +++--
>  5 files changed, 25 insertions(+), 30 deletions(-)

I tried to apply your patch, but git rejected it when applying to
scripts/common.bash.

Looking at common.bash from current master (commit 32f8ad451c5e, "Merge tag
'kvm-x86-2026.10.02' of https://github.com/kvm-x86/kvm-unit-tests into HEAD'),
there is no variable named 'current' in for_each_unittest().

Thanks,
Alex

> 
> diff --git a/arm/unittests.cfg b/arm/unittests.cfg
> index 12fc4468..df6f6d4e 100644
> --- a/arm/unittests.cfg
> +++ b/arm/unittests.cfg
> @@ -43,7 +43,7 @@ groups = selftest
>  [pci-test]
>  file = pci-test.flat
>  groups = pci
> -disabled_if = [[ "$TARGET" != qemu ]]
> +target = qemu
>  
>  # Test PMU support
>  [pmu-cycle-counter]
> @@ -220,7 +220,7 @@ test_args = its-migration
>  qemu_params = -machine gic-version=3
>  kvmtool_params = --irqchip=gicv3
>  groups = its migration
> -disabled_if = [[ "$TARGET" != qemu ]]
> +target = qemu
>  arch = arm64
>  
>  [its-pending-migration]
> @@ -230,7 +230,7 @@ test_args = its-pending-migration
>  qemu_params = -machine gic-version=3
>  kvmtool_params = --irqchip=gicv3
>  groups = its migration
> -disabled_if = [[ "$TARGET" != qemu ]]
> +target = qemu
>  arch = arm64
>  
>  [its-migrate-unmapped-collection]
> @@ -240,7 +240,7 @@ test_args = its-migrate-unmapped-collection
>  qemu_params = -machine gic-version=3
>  kvmtool_params = --irqchip=gicv3
>  groups = its migration
> -disabled_if = [[ "$TARGET" != qemu ]]
> +target = qemu
>  arch = arm64
>  
>  # Test PSCI emulation
> @@ -282,7 +282,7 @@ file = debug.flat
>  arch = arm64
>  test_args = bp-migration
>  groups = debug migration
> -disabled_if = [[ "$TARGET" != qemu ]]
> +target = qemu
>  
>  [debug-wp]
>  file = debug.flat
> @@ -295,7 +295,7 @@ file = debug.flat
>  arch = arm64
>  test_args = wp-migration
>  groups = debug migration
> -disabled_if = [[ "$TARGET" != qemu ]]
> +target = qemu
>  
>  [debug-sstep]
>  file = debug.flat
> @@ -308,7 +308,7 @@ file = debug.flat
>  arch = arm64
>  test_args = ss-migration
>  groups = debug migration
> -disabled_if = [[ "$TARGET" != qemu ]]
> +target = qemu
>  
>  # FPU/SIMD test
>  [fpu-context]
> diff --git a/docs/unittests.txt b/docs/unittests.txt
> index 921318a6..fa0eb03d 100644
> --- a/docs/unittests.txt
> +++ b/docs/unittests.txt
> @@ -125,15 +125,9 @@ The path and value cannot contain space, =, or shell wildcard characters.
>  
>  Can be overwritten with the CHECK environment variable with the same syntax.
>  
> -disabled_if
> ------------
> -disabled_if = <condition>
> +target
> +------
> +target = <target1> <target2> ...
>  
> -Do not run the test if <condition> is met. <condition> will be fed unmodified
> -to a bash 'if' statement and follows the same syntax.
> -
> -This can be used to prevent running a test when kvm-unit-tests is configured a
> -certain way. For example, it can be used to skip a qemu specific test when
> -using another VMM and using UEFI:
> -
> -disabled_if = [[ "$TARGET" != qemu ]] && [[ "$CONFIG_EFI" = y ]]
> +Restrict the test to the listed VMM targets, such as `qemu` or `kvmtool`.
> +By default, the test can run with either target.
> diff --git a/scripts/common.bash b/scripts/common.bash
> index 47c45660..0f8ae5d6 100644
> --- a/scripts/common.bash
> +++ b/scripts/common.bash
> @@ -16,7 +16,7 @@ function for_each_unittest()
>  	local check
>  	local accel
>  	local timeout
> -	local disabled_if
> +	local test_target
>  	local rematch
>  	local raw
>  	local current
> @@ -50,7 +50,7 @@ function for_each_unittest()
>  		if [[ "$line" =~ ^\[(.*)\]$ ]]; then
>  			rematch=${BASH_REMATCH[1]}
>  			if [ -n "${testname}" ]; then
> -				$(arch_cmd) "$cmd" "$testname" "$groups" "$smp" "$kernel" "$test_args" "$opts" "$arch" "$machine" "$check" "$accel" "$timeout" "$disabled_if"
> +				$(arch_cmd) "$cmd" "$testname" "$groups" "$smp" "$kernel" "$test_args" "$opts" "$arch" "$machine" "$check" "$accel" "$timeout" "$test_target"
>  			fi
>  			testname=$rematch
>  			smp="$(vmm_optname_nr_cpus) 1"
> @@ -67,7 +67,7 @@ function for_each_unittest()
>  			check=""
>  			accel=""
>  			timeout=""
> -			disabled_if=""
> +			test_target=""
>  			continue
>  		fi
>  
> @@ -97,8 +97,8 @@ function for_each_unittest()
>  		elif [[ $line =~ ^check\ *=\ *(.*)$ ]]; then
>  			current=check
>  			value=${BASH_REMATCH[1]}
> -		elif [[ $line =~ ^disabled_if\ *=\ *(.*)$ ]]; then
> -			current=disabled_if
> +		elif [[ $line =~ ^target\ *=\ *(.*)$ ]]; then
> +			current=test_target
>  			value=${BASH_REMATCH[1]}
>  		elif [[ $line =~ ^accel\ *=\ *(.*)$ ]]; then
>  			current=accel
> @@ -114,7 +114,7 @@ function for_each_unittest()
>  		[ -n "$current" ] && eval "$current=\$value"
>  	done
>  	if [ -n "${testname}" ]; then
> -		$(arch_cmd) "$cmd" "$testname" "$groups" "$smp" "$kernel" "$test_args" "$opts" "$arch" "$machine" "$check" "$accel" "$timeout"
> +		$(arch_cmd) "$cmd" "$testname" "$groups" "$smp" "$kernel" "$test_args" "$opts" "$arch" "$machine" "$check" "$accel" "$timeout" "$test_target"
>  	fi
>  	exec {fd}<&-
>  }
> diff --git a/scripts/runtime.bash b/scripts/runtime.bash
> index bf5e2125..67518ca3 100644
> --- a/scripts/runtime.bash
> +++ b/scripts/runtime.bash
> @@ -82,7 +82,7 @@ function run()
>      local check="${CHECK:-$9}"
>      local accel="${10}"
>      local timeout="${TIMEOUT:-${11:-90s}}" # TIMEOUT env var overrides unittests.cfg
> -    local disabled_if="${12}"
> +    local test_target="${12}"
>  
>      if [ "${CONFIG_EFI}" == "y" ]; then
>          kernel=${kernel/%.flat/.efi}
> @@ -130,9 +130,9 @@ function run()
>          accel="$ACCEL"
>      fi
>  
> -    if [[ "$disabled_if" ]] && (eval $disabled_if); then
> -        print_result "SKIP" $testname "" "disabled because: $disabled_if"
> -	return 2
> +    if [ -n "$test_target" ] && ! find_word "$(vmm_get_target)" "$test_target"; then
> +        print_result "SKIP" $testname "" "$test_target only, but TARGET=$(vmm_get_target)"
> +        return 2
>      fi
>  
>      # check a file for a particular value before running a test
> diff --git a/scripts/s390x/func.bash b/scripts/s390x/func.bash
> index 28c3a70c..d5e132ef 100644
> --- a/scripts/s390x/func.bash
> +++ b/scripts/s390x/func.bash
> @@ -18,9 +18,10 @@ function arch_cmd_s390x()
>  	local check=${10}
>  	local accel=${11}
>  	local timeout=${12}
> +	local test_target=${13}
>  
>  	# run the normal test case
> -	"$cmd" "$testname" "$groups" "$smp" "$kernel" "$test_args" "$opts" "$arch" "$machine" "$check" "$accel" "$timeout"
> +	"$cmd" "$testname" "$groups" "$smp" "$kernel" "$test_args" "$opts" "$arch" "$machine" "$check" "$accel" "$timeout" "$test_target"
>  
>  	# run PV test case
>  	if [ "$accel" = 'tcg' ] || grep -q "migration" <<< "$groups"; then
> @@ -36,5 +37,5 @@ function arch_cmd_s390x()
>  		print_result 'SKIP' $testname '' 'PVM image was not created'
>  		return 2
>  	fi
> -	"$cmd" "$testname" "$groups pv" "$smp" "$kernel" "$test_args" "$opts" "$arch" "$machine" "$check" "$accel" "$timeout"
> +	"$cmd" "$testname" "$groups pv" "$smp" "$kernel" "$test_args" "$opts" "$arch" "$machine" "$check" "$accel" "$timeout" "$test_target"
>  }
> -- 
> 2.56.1
> 
> 
