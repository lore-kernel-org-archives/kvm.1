Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081162;
	b=5lD/aF+BsWbxxfCd/6O/zvpo0amm32zUTGb4cd47kaJ6SV//FMcRfBXa8PNQcZ/SklZH
	 jx0BtU4oBip4Vc3z5C1Wltbi6l4dWC9YlYgx47f5Iglyo/CEqwLNzPCCpNvKtOJeeqAKa
	 m0jtLJDEEIue7IdKcxGyv/MxzTEvJ3UpTEtulyZa4aWuPcjIeHXRI7llbJCfCXWcwtjFm
	 FZiGmeSyl1nfVXMBQn993h7kDc+yAIl6S3mLjuQk4GIllQuonCa5DPONxi7dNYhA0mUDd
	 4Uf3L4ElKjPYyeiaM8N5LsuVuh+P8EDyYTZmNudZ6z1UczoLHpqUSFF8kZos4T7vVJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+8K9KKKNh+aSF7j6q8FK1f33Tu/m0cjPA3ON8bKEhBY=;
	b=cqiKE+0LukQQvaTETsPw0rXF3g22L+lTLOxYifclYMpUqwd0bsEtl9aPpODjQ3oUK/vV
	 1ImAEX/BpqUnomK8dyYLbTYj5emAfgOZ6SlHl9Zcc1HXey1v1IVWB1+Ap6UComa992vtr
	 WGCgZYlyCFlRMAzm2lH3+0m/kFPCC1MwgXGkUJBNXVSI6LO8i4l1h8Qwx+MKeIv1DpeTj
	 B4OXv9R8saISNrZ+CpDc+TTkV6am9EP8NL1NcZdv8LdwXJwS5G/e5i3LBgVScT/Qm+faW
	 m04FrnEkalgYlwpZRV3KMedjeG8UHZt2hRC+8xiWVsQ6/534dbOFWJHt3jyoqEvhD0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=aNWWHD18;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5937E606A329
	for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 13:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5937E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=aNWWHD18
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3aff83e1c17so16860231fa.1
        for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 05:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1797081159; x=1797685959; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+8K9KKKNh+aSF7j6q8FK1f33Tu/m0cjPA3ON8bKEhBY=;
        b=aNWWHD18KByeoGvPWLDwoWjZVq4FAyJLvKoa0ZbuIDJd9QXs0xoiHZaZkUVsAeVrCk
         baPt54fjjdJMcGxgpD5upZASXmZczDPeBAC+zcWvakfvFXIt2cO8JN1zJLvxqCatAqx8
         ojvSSUyizdpf5mtCjiCW+sFMWvWq13H6DhSwPlZaU2N2TgSREOWU5O8GVzXWKqbUHUWm
         zPPV+YrDPenZT7k1RUNRi6HxhKGMtOYCmLHKSpS69bKgD14fAZwVI3o/iDcXCMDFrq9C
         eIWOQ2zBnR1x1/9nZkStB8D9tkd31X1UaE2TFpxqFizOYHcVCyTpQ2DWMv71KXu9voML
         LiVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797081159; x=1797685959;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+8K9KKKNh+aSF7j6q8FK1f33Tu/m0cjPA3ON8bKEhBY=;
        b=ClO4uXOR4Q3pWZGOIzDzSaRQznU5hhHa8kR4MFLwYUBF8ZVEoVXOrHt2NbMuC24jhP
         S2p6h3ZiHk+xU186+/vXfHf6Y4qHepH7A970kLlW3SckbscbtmpMJT1wcdAMx4kfEfXW
         OzjoHVakYD96k464ujyVrdnj+/xQrBSHacei4U8xWyPidy3o7nF7AgrvoXpxIFB2Sq6E
         m5Qw+585Z0AIxcisjaG8MB74P1X+fV9jJh14Vn3k5lHiJ9jshmxGjUxN88WlLRX/HvrL
         ylGoFUDGHjEFXbSZxwK4zfYWuKBLTRuCQ1THYKJv4H3dLlEEiN8rSq02ToDw48ZNsqDw
         uEaA==
X-Forwarded-Encrypted: i=1; AL+hErEjWdhP5EcKWl5UYwf5VZJS1/g0XqfydXNtdYbPS0ioycfkkoLfs3oXlmCl0KvvV+7A0RE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUTmeA2GlK1h/xOkCIKGHhfNZVXnsD5GqZqUi7HGBQqqR/alB9
	LLfBbHXrHOXBuo5O8yv8vJJsDrVPZrLLLJrEJFfqkHLrDmY7JsabYBl3DYWJc0RH17o=
X-Gm-Gg: AZFdTZenLiNPyGDetoJvX/JSc2b0+LbVwkGR2HxQG7CZ9OfDT7g02Kzpiq7kbh3hrAO
	VKNOpPwU+uPu8cejygT8K4BPOKonzrVH5CktnCDWhCO7o7WFl6LnzNZNTt/ZwqpAnLEhJODtIdL
	r7xASafzoYD1VWd0tNQJXaduHmZl8aR4uRBUWRcJG6EjcKEQsDN45j5slnX4gvp5jtqZpPTu/QL
	l+qAViMgtySxHs5RvduR2T+B2mGtTwY84W+cbebddKJsmpV3XgxuRBiwFcUXnj2jkljF+e0a2ok
	TM6LqG1nN46q1X6il0kh22hFXHpPUJTloCbdZEXKMpA/koZBmJ/fFXxUkfsDLfbs1oM+kW96J2q
	8m5p8YoyKxzzzcLVsGyC1+Oojcb5r980iY5Y+UC8Wx9LwyrxSUKxGa4ampvMqGxxtLYuW99cg40
	GE9ZEgXAhTTuYYDNNd0I+tyBjtHf6oT/Vxz1BiZ8adH/DS/hATsHZeu7BnJh3loqgdRVmw5i8Uw
	0SiUmDx8NswblBr62pqqhIdUsTkvGPs+Lbf1QKVh/rEjO6gN2APZIJLljlgFQL+6JVIhdZf0D3T
	FdRbeez8mZecuyiQQ+vSgIfexW7P4M5OmyuxoIvBxJXi8tA3RJ/d4SegxUE=
X-Received: by 2002:a05:6512:2c90:b0:5c3:9bb4:a30e with SMTP id 2adb3069b0e04-5c51897fae4mr254251e87.56.1797081159190;
        Sat, 12 Dec 2026 05:12:39 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fc1sm85925e87.22.2026.12.12.05.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:12:38 -0800 (PST)
Date: Sat, 12 Dec 2026 14:12:34 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	jgg@ziepe.ca, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, jarkko@kernel.org, zohar@linux.ibm.com, 
	yeoreum.yun@arm.com, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 11/15] ctlv: Add operation dispatch
Message-ID: <ax1HvTr0trz-nl5X@FV6GYCPJ69>
References: <20261113155515.2510194-1-jiri@resnulli.us>
 <20261113155515.2510194-12-jiri@resnulli.us>
 <yq5azeul19kx.fsf@kernel.org>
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
In-Reply-To: <yq5azeul19kx.fsf@kernel.org>

Fri, Dec 04, 2026 at 02:03:58PM +0100, aneesh.kumar@kernel.org wrote:
>Jiri Pirko <jiri@resnulli.us> writes:
>

[..]

>Could we also add a helper here to select the child family's schema when
>decoding a request extension record?

[..]

>When evidence-get selects the parameters record, its cursor still uses
>the common attestation schema. That schema does not define the SPDM
>fields inside the record.
>
>Reading those fields therefore triggers WARN_ON_ONCE() in
>ctlv_message_input_slot()

I checked this a bit more, the posted series only has the reply side.
The request side is in the branch the cover letter links, in a patch
that comes after both series:

  ctlv: Add request-side extension reads
  https://github.com/jpirko/linux_mlxsw/commit/73fc6f5754fbac15a5f782da5798ddbc5dfbdd5a

It adds ctlv_ext_read(). The family that declares the point passes it
the record it selected from the request, and each family that fills
the point gets a generated _read() callback, next to _fill(), with the
cursor rebound to its own fields. That is the schema selection you ask
for.

The test family in that branch has both ends. ctlv-test declares the
point, and in drivers/ctlv/tests/ctlv_test.c does:

    ctlv_test_echo_values_extension_get(&extension, request);
    ctlv_ext_read(ctx, &extension);

ctlv-test-child fills it, and reads its field in
ctlv_test_child_extension_point_read() in ctlv_test_child.c:

    if (!ctlv_test_child_extension_point_extra_present(record))
        return;
    [..] ctlv_test_child_extension_point_extra_get(record) [..]

So for you, evidence-get calls ctlv_ext_read() on the parameters
record, and the SPDM family reads device-session-id and slot in its
evidence-parameters _read() callback.

Both callbacks are generated for every point a family fills, so the
one a point does not need is an empty function, as the TDX family's
_read() is in that branch.
