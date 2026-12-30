Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798629197;
	b=KsKSO7DemUErVW6zdQIqe7oJlxck8vNc43SrinTFB/OM5Bwl33Wqr3tnjr0qR/gohFQN
	 WiYnEa+MZj/2H31UIsZH0FpEMaQLj/ewtk7gnO75HaOXjn6g06Lig4DIyyAuwjWta/68O
	 QlkvIrLNpyqWjg8Xe7Y/gtzfdKq4++R3nqdxc21NDmWsHhOdi9CG0115oVgHyNKeOz26h
	 wV19QH/NgYiblSM/vc+U8IDDnBlySMyrPZiqc1EkG+toRzzSAVomXyxiXCRzqwnBfaRse
	 6tgzJSRsWysQeQ59oPoEBbkQxPq2T1QRPXyrdAOkDK88HyxmxVS09bivra1W9yqcVJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798629197;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TwZ7yXkhlvUxtCN0zD1cb4dx3ToXq/K45v83mcNMX8A=;
	b=uL2HA+KDG0VFXzokeEu8Ix6oObLr4+JHdGpqJmztVD6UoosLxTfeFHti3zPAijHKs4SI
	 QABCAgSkCeC+dl+LGkMeZ5k5hFxD9PPXy3knIlIq4LAqbagKpjMOsAv3l6oxKwJoyNgk8
	 Im2twmPBumBnZgyebznco70C4VgddQ+S9d1RpIs5ljMTlAzGgf/vIal1WPu/CQ6C9t04d
	 q/TngrrW8KUJJCxtDPOQFOu/CNVAgO+eIrp7O38rkaJkgiwGY5q5SLrqRXlEXqCvannvl
	 uinmgeiPz/5x4ZQFwcuMarVhwJcaP8voOM5aBthvQVUAhfHberuu5eP5ZkCUYJwrboA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gp/LVGX6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC0A9606A31F
	for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 11:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gp/LVGX6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F6B11F000D9;
	Wed, 30 Dec 2026 11:13:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798629197;
	bh=TwZ7yXkhlvUxtCN0zD1cb4dx3ToXq/K45v83mcNMX8A=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=gp/LVGX6uFCaI/gqEIHJ5YHHfa1gXsRU9UszycF9k7k1QQQhkAiko5ZeHjwuFmCUn
	 xjjjRhi7p2QBHrr9JvU6QkmO7VDWBjqU+d8OZLum/zBQ9f/b6Xtpf5y7GYvs2WKQo7
	 fVOivC7cC3aYoMVHOXTVED9uQEDnZE5JrYCXH/PTne5VPuj37omckjxs1XsGop8qtO
	 IGy8/hTXJDYwDIk3UPuoU5B8YoufRKkfwhTR47IC7xyELGTwqihm/aZxAzaMZaCVdj
	 IxZdpFwOuvUbqJtdhY1rXFUaW+hSncVoQOoFaAxo0wEU+gotdH/+jq3qAiQvIJnNcH
	 B0ukOhwJ6MAIA==
Message-ID: <sashiko-outbox-292748@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] vfio: selftests: Restore driver_override after
 rebinding devices
Reply-To: sashiko-reviews@lists.linux.dev
To: zengwenzheng <zengwenzheng@ncti-gba.cn>, kvm@vger.kernel.org
In-Reply-To: <20261230-vfio-override-v2-1-96f690e6c599@ncti-gba.cn>
References: <20261230-vfio-override-v2-1-96f690e6c599@ncti-gba.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 11:13:16 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] vfio: selftests: cleanup_devices() breaks non-vfio-pci
  override driver rebind
- [Medium] vfio: selftests: word splitting in bind() allows root file
  overwrite
- [Low] vfio: selftests: cleanup_devices() ignores driver_override and
  numvfs failures
- [Low] vfio: selftests: early return in cleanup_devices() skips
  remaining devices
--

commit 0fb8154f5071c96c980680455b1700dfe8f5146f
Author: zengwenzheng <zengwenzheng@ncti-gba.cn>

vfio: selftests: Restore driver_override after rebinding devices

This commit updates the VFIO selftest setup and cleanup scripts to save
the original driver_override value and restore it after rebinding the
device, while keeping the saved state on unbind or bind failure so cleanup
can be retried.

> diff --git a/tools/testing/selftests/vfio/scripts/cleanup.sh b/tools/test=
ing/selftests/vfio/scripts/cleanup.sh
> index 69c922d8aafb6..a97532976d9f5 100755
> --- a/tools/testing/selftests/vfio/scripts/cleanup.sh
> +++ b/tools/testing/selftests/vfio/scripts/cleanup.sh
> @@ -5,20 +5,36 @@ source $(dirname -- "${BASH_SOURCE[0]}")/lib.sh
>  function cleanup_devices() {
>  	local device_bdf
>  	local device_dir
> +	local driver
> +	local ret=3D0
> =20
>  	for device_bdf in "$@"; do
>  		device_dir=3D${DEVICES_DIR}/${device_bdf}
> =20
>  		if [ -f ${device_dir}/vfio-pci ]; then
> -			unbind ${device_bdf} vfio-pci
> +			if ! unbind ${device_bdf} vfio-pci; then
> +				ret=3D1
> +				continue
> +			fi
> +			rm "${device_dir}/vfio-pci" || return 1
>  		fi

[Severity: Low]
Should this set ret=3D1 and continue like the unbind and bind error paths
instead of returning immediately?  During multi-device cleanup, an early
return here abandons cleanup for all remaining devices in the loop.

> -		if [ -f ${device_dir}/driver_override ]; then
> -			clear_driver_override ${device_bdf}
> +		if [ -f ${device_dir}/driver ]; then
> +			driver=3D$(cat "${device_dir}/driver")
> +			# Keep the temporary override for vfio-pci, but let
> +			# other drivers match their normal PCI IDs.
> +			if [ -f "${device_dir}/driver_override" ] && [ "$driver" !=3D vfio-pc=
i ]; then
> +				set_driver_override ${device_bdf} ""
> +			fi

[Severity: Medium]
Does special-casing only vfio-pci break rebinding for other
override-dependent drivers?

VFIO PCI variant drivers such as mlx5_vfio_pci use
PCI_DRIVER_OVERRIDE_DEVICE_VFIO, and drivers like pci-stub have no normal
id_table.  Clearing driver_override makes pci_match_device() fail bind
with -ENODEV, leaving the device unbound on every retry.

The same -ENODEV happens for an SR-IOV VF when its PF has
sriov_drivers_autoprobe set to 0, since pci_device_can_probe() requires
driver_override.  If driver_override was cleared externally for a device
originally bound to vfio-pci, skipping the write also fails rebinding.

Since normal drivers without support_driver_override cannot match via
driver_override, could cleanup try bind with driver_override cleared and
fall back to setting driver_override to "${driver}" before retrying bind?

> +			# Keep the saved state so a failed bind can be retried.
> +			if ! bind ${device_bdf} "${driver}"; then
> +				ret=3D1
> +				continue
> +			fi
>  		fi

[Severity: Medium]
Can quoting "${driver}" here allow arbitrary file overwrite as root via
word splitting inside bind()?

Previously $(cat ${device_dir}/driver) was split before bind() was called,
so $2 inside bind() could not contain whitespace.  With "${driver}" quoted,
bind() still expands ${2} unquoted:

tools/testing/selftests/vfio/scripts/lib.sh:bind() {
	write_to /sys/bus/pci/drivers/${2}/bind ${1}
}

If a local user controls ${DEVICES_DIR} under /tmp and puts
whitespace-separated tokens in ${device_dir}/driver, word splitting
detaches /bind and passes attacker-chosen path and data to write_to().
Quoting the path argument in bind() and write_to() avoids the split.

> -		if [ -f ${device_dir}/driver ]; then
> -			bind ${device_bdf} $(cat ${device_dir}/driver)
> +		if [ -f ${device_dir}/driver_override ]; then
> +			set_driver_override ${device_bdf} "$(cat "${device_dir}/driver_overri=
de")"
>  		fi
> =20
>  		if [ -f ${device_dir}/sriov_numvfs ]; then
> @@ -27,11 +43,12 @@ function cleanup_devices() {
> =20
>  		rm -rf ${device_dir}
>  	done
> +	return "${ret}"
>  }

[Severity: Low]
Should failures from set_driver_override and set_sriov_numvfs also set
ret=3D1 and continue instead of falling through to rm -rf ${device_dir}?

Because cleanup.sh does not use set -e, a failed sysfs write here deletes
the saved recovery state and lets cleanup_devices() return 0.

If these steps preserve ${device_dir} for retry, ${device_dir}/driver and
${device_dir}/driver_override will also need to be removed once each step
succeeds, since retrying bind on an already-bound device fails with
-EBUSY in __driver_probe_device().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-vfio-overr=
ide-v2-1-96f690e6c599@ncti-gba.cn?part=3D1
