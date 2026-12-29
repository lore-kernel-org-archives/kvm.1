Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532944;
	b=ibhq4sJTaHKavV6igj4ThfRjux4v+mN6Sz379a8Efd2+udvUISl00K4TmJi0iR/25qNC
	 yIEitnoXnGpRcwpfEHmXf/dX/S/bdXtgzdXX9LnTqpBN3t940cL2WWkCMdPp171H8hmCk
	 AZuUytZEJSE50dL0PVwI5Fxq/ankehm+OzvKOjOsJ1NjBToBRsglF+oWkQHiZJTROEfQQ
	 b5o95GHYDGKuCK74jHgv8kC8chyirJkV8db0ZIayryFRdgPESJP8E5N4EuEQkUNUj3cBv
	 KWeogjJqKvyFKlk0mch+Q7ZGyWgKx/v/sngdsJk4AgD+aPwtsGXv33IMk1Jr3l6OpMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532944;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1kDKlYxlXupnnxAMozm3EHOYHI+VezaZmH2RrcqMzpo=;
	b=ASEkefv1cdTAFvPDxWSrnCsyqu7BQ74bqqLwkQrAm0iwbTo266Ejjks/C5BBGywMaO57
	 obCS2aXd3TXmXj5Zq1djML3gCOQC8aB+XzYe3PMcd3OwkoIw4xBtG0Jlsr8/vyJjgbTNo
	 kiYw8sinU29932+XBZNearBVMRZy6aRyuonl7xBf7UiflN04eBnwVMnA08SIxMAihcmea
	 dASGWKNwpotQ6m/vZecAcsm44ECr2S7+hMl/zJlUUBMPCiBNvD2BCFLx1RSD8AJlVNerA
	 qHEG2iQ+dZ+zHHsg32Zb0azCbnxJNmRb0icyvEFEIYQ43CUOSN/wAVA5RN3jlS2ukug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jGRqWqaO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7BE9606A31F
	for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 08:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jGRqWqaO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8EEB1F000D9;
	Tue, 29 Dec 2026 08:29:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798532943;
	bh=1kDKlYxlXupnnxAMozm3EHOYHI+VezaZmH2RrcqMzpo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=jGRqWqaOjw9q+Wn4oPqNZQiA4VZLZjVQsqAeQXmE5RzbHh9btDhRr7jePKDCDeaFr
	 PCV57MsvpPnDC6lWcdsNqHo23Bn9XaTKAp2zSn31ZFQbm1yI8u0gvm9G2tFJ1FSwjn
	 sARaMml5nVCt2lGFAZ77mWMCtJhzh/IVnkmRMsIciX1hDxiuyZSRfaq5fOxXVYvaoT
	 VcJp/PGz0cOezA663mHpwlt3cxRDbIrLu+tmWQKROTaEXDRST1HR7VL+aKCCc3OWut
	 8zVAvUoQYMXc7IDDqARphm1dW5EiAdcbv15DXfFCD5+c0g3ePgZWV98LitsngColYV
	 su/93fIejxGLw==
Message-ID: <sashiko-outbox-291275@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vfio: selftests: Restore driver_override before
 rebinding devices
Reply-To: sashiko-reviews@lists.linux.dev
To: zengwenzheng <zengwenzheng@ncti-gba.cn>, kvm@vger.kernel.org
In-Reply-To: <20261229081845.1907213-1-zengwenzheng@ncti-gba.cn>
References: <20261229081845.1907213-1-zengwenzheng@ncti-gba.cn>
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
Date: Tue, 29 Dec 2026 08:29:03 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] vfio: selftests: restoring driver_override before bind fails
  with ENODEV
- [Low] vfio: selftests: setup.sh creates driver_override marker before
  mutation
--

commit ffc11f9fe5d37a848a60653049d4012b2eb078d9
Author: zengwenzheng <zengwenzheng@ncti-gba.cn>

vfio: selftests: Restore driver_override before rebinding devices

This commit saves the original sysfs driver_override value in setup.sh and
restores it in cleanup.sh before rebinding the original driver, using
printf and quoting to preserve arbitrary values.

> diff --git a/tools/testing/selftests/vfio/scripts/cleanup.sh b/tools/test=
ing/selftests/vfio/scripts/cleanup.sh
> index 69c922d8aafb6..ddec264406592 100755
> --- a/tools/testing/selftests/vfio/scripts/cleanup.sh
> +++ b/tools/testing/selftests/vfio/scripts/cleanup.sh
> @@ -14,7 +14,7 @@ function cleanup_devices() {
>  		fi
> =20
>  		if [ -f ${device_dir}/driver_override ]; then
> -			clear_driver_override ${device_bdf}
> +			set_driver_override ${device_bdf} "$(cat "${device_dir}/driver_overri=
de")"
>  		fi
> =20
>  		if [ -f ${device_dir}/driver ]; then

[Severity: Medium]
Can restoring driver_override before bind break rebinding a native PCI
driver with -ENODEV?

Writing driver_override does not unbind an active driver, so a device
bound to a native driver can enter setup.sh -f with a non-empty
driver_override.

In bind_store() -> pci_match_device() -> device_match_driver_override(),
the bind fails if driver_override differs from the saved driver or names
a driver without support_driver_override.

Because cleanup.sh does not run with set -e, the device is left unbound,
any sriov_numvfs restore fails, and the saved device directory is still
removed.  Clearing driver_override before bind when needed and restoring
it afterward would avoid this regression.

[ ... ]

> diff --git a/tools/testing/selftests/vfio/scripts/setup.sh b/tools/testin=
g/selftests/vfio/scripts/setup.sh
> index 7eacd301f0c70..d0a3a5a1d6282 100755
> --- a/tools/testing/selftests/vfio/scripts/setup.sh
> +++ b/tools/testing/selftests/vfio/scripts/setup.sh

[ ... ]

> @@ -58,7 +59,14 @@ function main() {
>  			exit 0
>  		fi
> =20
> +		# sysfs reports an unset driver_override as "(null)".
> +		IFS=3D read -r driver_override < /sys/bus/pci/devices/${device_bdf}/dr=
iver_override
> +		if [ "${driver_override}" =3D "(null)" ]; then
> +			driver_override=3D""
> +		fi
> +
>  		mkdir -p ${device_dir}
> +		printf '%s\n' "${driver_override}" > "${device_dir}/driver_override"
> =20
>  		numvfs=3D$(get_sriov_numvfs ${device_bdf})
>  		if [ "${numvfs}" ]; then
> @@ -73,7 +81,6 @@ function main() {
>  		fi
> =20
>  		set_driver_override ${device_bdf} vfio-pci
> -		touch ${device_dir}/driver_override
> =20
>  		bind ${device_bdf} vfio-pci
>  		touch ${device_dir}/vfio-pci

[Severity: Low]
Does creating ${device_dir}/driver_override before set_driver_override
break the rollback marker ordering under set -e?

The other markers (sriov_numvfs, driver, vfio-pci) are written only after
their sysfs write succeeds.  If setup.sh fails at set_sriov_numvfs,
unbind, or set_driver_override, cleanup.sh will still write the saved
value back to driver_override, clobbering any intervening change.

Saving ${device_dir}/driver_override right after set_driver_override
succeeds would keep cleanup.sh from touching attributes that setup.sh
did not change.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229081845.1907=
213-1-zengwenzheng@ncti-gba.cn?part=3D1
