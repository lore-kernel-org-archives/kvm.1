Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.130.129.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940576;
	b=icaKb1FwQvxp5poZeeYGv1u+QlZhOFFqIFhn/qeCkn28gvDMUyn7Fr7T+4BR0t8fIfPI
	 McBl3YrRQ+Q+i7VDVjR6WzvAAJW6KPwwV0D4F198dOfJohb7npLlF0O/PFtzdeOuCjcmg
	 eJXL+sbWJSr8VoZRQOm8jvwHPB7QYOOLLpCji09nEhJ0KIgemxTF+bKxeXngXRA3sIYy2
	 IlxW8MjTEFpFOuQclSBVONEd13wkbohAKTiMiHIQRd2qGwpwn1RwR/P1mPiyfZvNsG8s1
	 m3j4+GHkZQ/Mbqe/LFbZJDmhPOQk3zp/ssvVy5dqNVVb8ZuvAKg8QM9a8NpxNeIzljw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940576;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Content-Type;
	bh=m1TI7ew5yvGUUdB1tvRrXH+CgCJSD0JKogGdfsxyaYE=;
	b=GXSgk7vx8AYN7ixWvVkK/XDqNoOZfDSUdlDWZTx62q+dhXjFIOBQTND1b21Z9uTbkb9V
	 aV8nkSjCVwpWTblv2SH4XwgmoZ9aNCA60/9ooM8FpGqzhChttjx7Bdw62pUQ2Z0MN/235
	 sCzklY5RJMXfUInaXS9qjZAoKqvUKDZDAe4j/Jqr5tgfVRGClCJ534BzO/7o0xCiFBHt8
	 4BoTxARktJqM3H90o3KazF4nNCTvi/2+ucpcfWysglim/H3zzqjx315hEjQj6KWjsk6mt
	 MQKfTUNL7kEpofCcL1oM/1XYC5KQFOC+0PCDAHJsSlTJGFAtNQhCMnPREvpReKeKk9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pond.sub.org;
	spf=pass smtp.mailfrom=pond.sub.org;
	dkim=pass header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=C9vzuFxE;
	arc=none smtp.remote-ip=94.130.129.15
Received: from oxygen.pond.sub.org (oxygen.pond.sub.org [94.130.129.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 822A6606A338
	for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 11:56:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 822A6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pond.sub.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pond.sub.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=C9vzuFxE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
	t=1797940546; bh=tO0gEYZuWRt8Y8VFm3OqKd+E6Hd02FHK1Md46KxDDoY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=C9vzuFxEfKA3w+5t3qJDTJlDgXJMZMPjEo9g0tLZhWxgICJabGSLIDkbhfsBwrzNh
	 CjxWrbeLII6vqioqcwoAzsgVMBLRPfRV1Jl4dWZTe/D1frJQaIKQcL5/vVERkoumEc
	 +3h0B7p0VwHRZNprDRGxt2p0lTvtRCrpp5MW9J58=
Received: from blackfin.pond.sub.org (p200300d36f48e600030f207ad144a0d1.dip0.t-ipconnect.de [IPv6:2003:d3:6f48:e600:30f:207a:d144:a0d1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by oxygen.pond.sub.org (Postfix) with ESMTPSA id 3B84520599;
	Tue, 22 Dec 2026 12:55:46 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
	id 1EBD821E6756; Tue, 22 Dec 2026 12:56:00 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: berrange@redhat.com,  kchamart@redhat.com,
  pierrick.bouvier@oss.qualcomm.com,  peter.maydell@linaro.org,
  mst@redhat.com,  cohuck@redhat.com,  pbonzini@redhat.com,
  eblake@redhat.com,  enju.kohei@fujitsu.com,
  lorenzo.pieralisi@linaro.org,  gshan@redhat.com,  michael.roth@amd.com,
  qemu-devel@nongnu.org,  qemu-arm@nongnu.org,  kvm@vger.kernel.org
Subject: Re: [PATCH v8 02/24] target/arm: Add confidential guest support
In-Reply-To: <20261217213757.2945959-3-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
	<20261217213757.2945959-3-mathieu.poirier@linaro.org>
Date: Tue, 22 Dec 2026 12:56:00 +0100
Message-ID: <87wlp1ttpr.fsf@pond.sub.org>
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

Mathieu Poirier <mathieu.poirier@linaro.org> writes:

> From: Jean-Philippe Brucker <jean-philippe@linaro.org>
>
> Add a new RmeGuest object, inheriting from ConfidentialGuestSupport, to
> support the Arm Realm Management Extension (RME). It is instantiated by
> passing on the command-line:
>
>   -M virt,confidential-guest-support=<id>
>   -object rme-guest,id=<id>
>
> This is only the skeleton. Support will be added in following patches.
>
> Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
> Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
> ---
>  docs/system/confidential-guest-support.rst |  1 +
>  qapi/qom.json                              |  1 +
>  target/arm/kvm-rme.c                       | 42 ++++++++++++++++++++++
>  target/arm/meson.build                     |  5 ++-
>  4 files changed, 48 insertions(+), 1 deletion(-)
>  create mode 100644 target/arm/kvm-rme.c
>
> diff --git a/docs/system/confidential-guest-support.rst b/docs/system/confidential-guest-support.rst
> index 58732d658f95..2d0b5c1b2654 100644
> --- a/docs/system/confidential-guest-support.rst
> +++ b/docs/system/confidential-guest-support.rst
> @@ -44,5 +44,6 @@ Currently supported confidential guest mechanisms are:
>  * POWER Protected Execution Facility (PEF) (see :ref:`power-papr-protected-execution-facility-pef`)
>  * s390x Protected Virtualization (PV) (see :doc:`s390x/protvirt`)
>  * AWS Nitro Enclaves (see :doc:`nitro`)
> +* Arm Realm Management Extension (RME)
>  
>  Other mechanisms may be supported in future.
> diff --git a/qapi/qom.json b/qapi/qom.json
> index 47fb6306a427..491fa2d98bbe 100644
> --- a/qapi/qom.json
> +++ b/qapi/qom.json
> @@ -1304,6 +1304,7 @@
>      { 'name': 'pr-manager-helper',
>        'if': 'CONFIG_LINUX' },
>      'qtest',
> +    'rme-guest',
>      'rng-builtin',
>      'rng-egd',
>      { 'name': 'rng-random',

Note for later: the QAPI object type is unconditional.

> diff --git a/target/arm/kvm-rme.c b/target/arm/kvm-rme.c
> new file mode 100644
> index 000000000000..42e1d1e7b859
> --- /dev/null
> +++ b/target/arm/kvm-rme.c
> @@ -0,0 +1,42 @@
> +/*
> + * QEMU Arm RME support
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + *
> + * Copyright Linaro 2026
> + */
> +
> +#include "qemu/osdep.h"
> +
> +#include "hw/core/boards.h"
> +#include "hw/core/cpu.h"
> +#include "kvm_arm.h"
> +#include "migration/blocker.h"
> +#include "qapi/error.h"
> +#include "qom/object_interfaces.h"
> +#include "system/confidential-guest-support.h"
> +#include "system/kvm.h"
> +#include "system/runstate.h"
> +
> +#define TYPE_RME_GUEST "rme-guest"
> +OBJECT_DECLARE_SIMPLE_TYPE(RmeGuest, RME_GUEST)
> +
> +struct RmeGuest {
> +    ConfidentialGuestSupport parent_obj;
> +};
> +
> +OBJECT_DEFINE_SIMPLE_TYPE_WITH_INTERFACES(RmeGuest, rme_guest, RME_GUEST,
> +                                          CONFIDENTIAL_GUEST_SUPPORT,
> +                                          { TYPE_USER_CREATABLE }, { })
> +
> +static void rme_guest_class_init(ObjectClass *oc, const void *data)
> +{
> +}
> +
> +static void rme_guest_init(Object *obj)
> +{
> +}
> +
> +static void rme_guest_finalize(Object *obj)
> +{
> +}
> diff --git a/target/arm/meson.build b/target/arm/meson.build
> index 0369f96b4cc6..9d322a7aad28 100644
> --- a/target/arm/meson.build
> +++ b/target/arm/meson.build
> @@ -31,7 +31,10 @@ arm_common_user_system_ss.add(when: 'TARGET_AARCH64', if_true: files(
>  arm_common_system_ss.add(files(
>    'arm-qmp-cmds.c',
>  ))
> -arm_system_ss.add(when: 'CONFIG_KVM', if_true: files('hyp_gdbstub.c', 'kvm.c'))
> +arm_system_ss.add(when: 'CONFIG_KVM', if_true: files(
> +  'hyp_gdbstub.c',
> +  'kvm.c',
> +  'kvm-rme.c'))

The QOM type exists only if arm_system_ss is linked and KVM is enabled.

Because we support only target-independent conditionals in the  QAPI
schema (since merge commit d2e9b78162e), the QAPI object type needs to
be unconditional.  Okay.

Aside: because of cases like this one, management applications should
use QOM introspection to find out whether the a QOM type exists, not
query-qmp-schema.

When the QOM type doesn't exist, attempts to use it fail like "invalid
object type: rme-guest".  Okay.

What happens when the QOM type exists, but we're not using KVM?  At this
point in the series, nothing, because the methods are still empty.  At
the end of the series?

>  arm_system_ss.add(when: 'CONFIG_HVF', if_true: files('hyp_gdbstub.c'))
>  
>  arm_user_ss.add(files('cpu.c'))
