Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211835;
	b=NDBRnHhQ65vAGDkJov2yoyr952SXfC3yJ4kHRgd0AJr+5r56T/RgDceN8GAENvy3XRHc
	 jBEqPRoTHXRnBCRk+gWeI3vFtCmVpobOz/BXp5/LxL1GRPJlup9Dwo/MpR1r5crPyVoid
	 BEmHLEIUyWFvM9Do5dWeR7OuejG25EF6Uj0CJGGFADOCxRMJ5y3E2j2qXU32lIm5GtGkY
	 C1v1mgzQUXFtuVKdUAZbEkBxsS8jX1RuJ5rLSj7cOL3ffwEa1VxaVUFysjo2QoRLveAlh
	 xMq4bkqYs39g3ZS/RtZWzMY6rz8YSBCFskK5EYkk5kAHkiiYewihHJCcDFdgABKuZkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211835;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FDcLjUoPYSWowRkVG7Mq6RVMFASOiwAMwGG+nINSVRE=;
	b=iDWzsipWAtA0RqinRq12VhLul0UHNfkkEbPFcu+Gw8wNjEWxJpobkXSEyojNE+jbt/us
	 9mAkjyZRMLoGAFdHbrvE/5F7B7RnE9vwewHqGgIU498dBIb/h5cuGJIUiFX+ESS3XTgyx
	 p4jQvBwPkv3vRbAxGS7LuUHLiKrkl+6PsUN0+cMZkQJILkxEi7NfZwo6lCtTXOzPtW5TE
	 fQfkyE08MvNPLiUNI/UT9bHWbNyAbUWw4LkoafUK/9qwDGU/EaR6h3yWeHjNN8orHYmNp
	 VtmQCPWpR4k2nzJivtscFZIlhzosvhdDKL0bfJKiP860ECCd+w69Jl4fhIggJ/+78Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="huQNZuR/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06C64606A31D
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 01:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=huQNZuR/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE3431F00936;
	Mon, 14 Dec 2026 01:30:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211834;
	bh=FDcLjUoPYSWowRkVG7Mq6RVMFASOiwAMwGG+nINSVRE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=huQNZuR/VOAS9RluMgrkeW5/UfGA4G5bWwHcPICM9W0CzdDcBYWTu92wOhA/PZbzu
	 p0BLa+JhKH1rnTcIoQZunqGw6hp0ehQka77hrMHgsGkY8/K8u8ql9wf0/fU37vz3pe
	 VP74kydsE3N/HvOtxuE8Bqv4WxfZM3F/afeAdu1wMmgJXQq8SzXWVGrJ/X4plNQqDM
	 f8ULuExEJE7uWgwZsHsWBgTDU8L76H86TMZQh9QkMF8ChEbOQVzyxMk9tDp1Fe8RbA
	 uEJ14HrYej4hk4hDO9NdVM5BKLS43g/gpKPpeMEm6/9sd509dY4WJtrb5JeTPBNeAl
	 mVsWDbF5nj9CQ==
Message-ID: <sashiko-outbox-267573@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 01/18] liveupdate: Export symbols needed by modules
Reply-To: sashiko-reviews@lists.linux.dev
To: "Samiullah Khawaja" <skhawaja@google.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261214011648.1324877-2-skhawaja@google.com>
References: <20261214011648.1324877-1-skhawaja@google.com>
 <20261214011648.1324877-2-skhawaja@google.com>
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
Date: Mon, 14 Dec 2026 01:30:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] liveupdate: UAF in liveupdate_unregister_file_handler() on
  module_init() error
--

commit c2a9a361298a2b7c7ef405283d0835a04dbda7ee
Author: Vipin Sharma <vipinsh@google.com>

liveupdate: Export symbols needed by modules

This commit exports liveupdate_register_file_handler() and
liveupdate_unregister_file_handler() with EXPORT_SYMBOL_GPL() so loadable
modules can register live update file handlers.

> diff --git a/kernel/liveupdate/luo_file.c b/kernel/liveupdate/luo_file.c
> index 9bda37b0dc4f1..de6c7fe6f4fa0 100644
> --- a/kernel/liveupdate/luo_file.c
> +++ b/kernel/liveupdate/luo_file.c
> @@ -936,6 +936,7 @@ int liveupdate_register_file_handler(struct liveupdat=
e_file_handler *fh)
>  	up_write(&luo_register_rwlock);
>  	return err;
>  }
> +EXPORT_SYMBOL_GPL(liveupdate_register_file_handler);
> =20
>  /**
>   * liveupdate_unregister_file_handler - Unregister a liveupdate file han=
dler
> @@ -953,6 +954,7 @@ void liveupdate_unregister_file_handler(struct liveup=
date_file_handler *fh)
>  	luo_flb_unregister_all(fh);
>  	list_del(&ACCESS_PRIVATE(fh, list));
>  }
> +EXPORT_SYMBOL_GPL(liveupdate_unregister_file_handler);

[Severity: Medium]
Can exporting these symbols lead to a use-after-free of fh and its module
if a modular caller's module_init() fails after registering a file handler?

Because liveupdate_register_flb() requires fh to be registered first, a
module can register fh before failable init steps.  While module_init()
runs, mod->state is MODULE_STATE_COMING, so module_is_live() returns true
and try_module_get(fh->ops->owner) succeeds.

CPU0                                CPU1
do_init_module()
  /* mod->state =3D MODULE_STATE_COMING */
  mod->init()
    liveupdate_register_file_handler(fh)
                                    luo_open()
                                      ...
                                        luo_file_deserialize_one()
                                          try_module_get(fh->ops->owner)
                                          /* succeeds while coming */
                                          luo_file->fh =3D fh
    /* later init step fails */
    liveupdate_unregister_file_handler(fh)
    return err
  free_module(mod)
                                    luo_file_unpreserve_files()
                                      luo_file->fh->ops->unpreserve(...)
                                        <-- use-after-free

liveupdate_unregister_file_handler() does not check for active luo_file
references, and do_init_module() unconditionally calls free_module() on
init failure regardless of mod->refcnt.  Later session teardown then
dereferences freed luo_file->fh and calls into freed module text.

Calling luo_flb_unregister_all(fh) while active luo_file entries remain
also empties fh->flb_list and leaks active flb references.

Could luo_file_deserialize_one() and luo_preserve_file() require the
handler's module to be in MODULE_STATE_LIVE before binding a luo_file?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214011648.1324=
877-1-skhawaja@google.com?part=3D1
