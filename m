Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796396619;
	b=KLz/VSqVvwqgSQy8EPxjjt9RILB1i7e2b/GJd4xKN8759N2TjczCdVKM7+IN22F3XCrO
	 rV9dAA8qe4OO+4UUNsmUJ1wdSARC46BKXsJMxUNua+VnNhmX4Hqoxqk+SC0hQRe7Z9Epr
	 ACUwJjf+Nm8favNbsOHehlaJKH/HMVIaWvy5qTQAZ4QRrWi/prhLI7QeZSIeNnkf7tC8C
	 WiG88lhUQDppDK48ne2d5v//qOtq085tViqNuFnOM5ErInNqs02VPg7fMM/QqWhYt4K0v
	 q1bVFZorGjtosm/xGweBcYlUA6fIdRaPz+g8xILK+B6KfCQwIOsenFheUim+CBU2N8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396619;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BfHNonSiQ7PSPL6TY2lcZtD3RYgUN16QWyXuWOjyv0Y=;
	b=t4nlasGXfvPY9mPcwBnP8oj+hJb1o8veN9IsB96O9nmsuYZv+vpv49hwjheZ0VgJzECU
	 KXznbWPCQfT8wY8OisfBK0u77hZilF9pJH8YHUJIm2gO81HwBQ81MiYh7tiU7dE1eBit0
	 pLGGwcZh7+tQw2OmDPjAQ7C/jTkdzkhMuc/2WzSyH92fzUxC87zFG6N9aRyLDzF6RGVJh
	 JL3IyNCWUDaF7kXUn6nJVmsiBsnLCRIuRYDVI5X0TBanweAaVpXhuqUCrANVMiRqrqtwG
	 oKRJvvN6/qlOKeVoZ2z3B1fNfxoQRZ6RA0n+hSqRMur5gXiBQc++O5hHdddeubpcftA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=MzQIQmV6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vsCnYs6I;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B6E0606A322
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 15:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B6E0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=MzQIQmV6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vsCnYs6I
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id 7DDA51D001B9
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 10:03:37 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Fri, 04 Dec 2026 10:03:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796396617;
	 x=1796483017; bh=BfHNonSiQ7PSPL6TY2lcZtD3RYgUN16QWyXuWOjyv0Y=; b=
	MzQIQmV6MotNhevuLMfOoZCWd19RLpBYE7z0IeT8RBASRKo7fwu3f2WzITTAIwQU
	XyDc/qIruFiPyKBDc6IjkB51ayAgoU/OgsxekSv1mbuoW6szH+pp9lUds0nUct6r
	Xmdk2Ir1XZ09IL8UYwJf+NZoG3QTR6jR+TBDduoiuV+km69UVESOsmXmkvfNNE/h
	RJwO/c2yKshwGXsms0ybWK9YTA69W1pFZ5QSSctbWb4vwAoTl/9JVmmAmKjp1Th3
	jzIAx2aSkEZ3Yla87YAAXobZ7JvYpHG9b5E5xSlRPKa/3YuL/VsOZSTyV0f85uxF
	ckbPT4XbPSdmVigtEuHpLg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796396617; x=
	1796483017; bh=BfHNonSiQ7PSPL6TY2lcZtD3RYgUN16QWyXuWOjyv0Y=; b=v
	sCnYs6I8Zvw687AC6uCkv8nmmD4Fwx7/6fuM6cswF6UOA6ccAEsneEP790Vfr816
	nV6QjQl52wiTfxFU7JqlG9azlYJgyP0mDnsQX/T0Z723c2jalXMXzeeEuJytsDBh
	QYNb0WhmdRqRy//B3/NzW8iJIl1T6r02T0Vy3ZIOL8eajAf6pVNCM1lLLmp8kTev
	6YGpYNeRlGPsPZYqHiciyZ68CJSfiQJXoAzXlnkJoLg6DBFtJOVpWPa7ncdr5k6v
	H0sDeSN+vDlDG/gQCOAh83SwDLobP1azPyQmFbTPXZm+CyVVYMAeEWOOBUIApuIH
	BgR2fz6h/GqvdTLFLEHUA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796396617; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+; rt=PGt2bUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:NJMNp8E98IEur8hzeyF22pI9pRudobT1LgdF87HLLxx7Iyy
	SQOqEf+e55TuQ0kPOY5VsblWzUkd+hJidJ/tSiCgC4SJ2C1oD/QwBKqMJDbbORQD
	2Kt0Va9TEgzCuBbEqJJZ0SUiJup/De/JEa/h6iCiKJfJlm44J47O8I8NtvMX6CZY
	09h25E30gzUqVpyboTSI5gT2Y20DzMaGizSLFIiKBaD1jKRpNzqLaP4s5x42evgE
	DJvhgxfKe986MT6kIQ3H4jjf/DsFit0EDL5SUvZoNWqC+3FvHX8j3Il5vZjUsWGy
	ApsoghTo75fius08NuVVYp90u8w1OQJsgtd5jYg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:INH3bd1JmKCpqrPzVzCadIbB8H0GyikrxJwAfeyQo+I=:AZ7vUIDUyOEbUuwLLV2VLL19Dt+YcnWdUjGEJODh9+o=;
X-ME-Sender: <xms:SdYSa5n30VYorvG37aM8szg-jZxDvDPyNYVSNqFr680veoZ5VfUMgg>
    <xme:SdYSa8TZtzyQYZ5eDUnMY4Sy3gFOMKne-umJvSG7Wh10xPmIByfhZtqzH27cV-iGP
    OnWcDnqqlelVyc7kR7Qmjm4AzUobHCzsI4O6f3vjveJLZ1al82Q1vs>
X-ME-Received: <xmr:SdYSa9DYG_VXYTSWfg7Z7FWbeCUaWI8jp2rZ9aJ0Bz4mtjMIQnkHiRlf_GwDnA>
X-ME-Proxy-Cause: dmFkZTFwG+8j3TnIXxZr2bcD8V7G7RR60PJlmbQ8QJBMe+1qvhSe6qCX9VyBPzmDmUCoth
    kUoTk2orPZyse/1/mUKmC5urqWC+D7C+oPfFa5DK+tAqOVwnF24QVLxDXH8ZzqBn2i/X/S
    r53J+KqD899d8eVpp2er6DYudaavD4tuvjBMCsRocZT4UkhdbVNqNghGR/oXcIpxv4AKkJ
    UsAnzyb5ICYk+M7O0jdFCIH+TZScHIv8n6eeR1+wmoE+0i3GGcOl07Go1BrD4o5WHisClT
    CipS7G2Qo3lDkGR78utGwVhzo2JCfeGJjTFR6XCV8m5Sc4Z6GpYA2+8ELr+J7r5QmdlTYx
    22P/wkDLQ6jqTXtvOo832/fw2hxsh4uy/rd8Sea18gwWhlojFxZmogOnhLMdqYhB1C8VcU
    bkA39jQCBigHWhn+sAWRHqaBVevI8Rvt8H4stlfN/yzXU+ph2G//FCzHGB7rgavPBfjYcB
    1vv3DG/c1hz6NAWlpQivlVbaP0N2PXXkGFQzm35s8G4Fu+D//0+7A2kVPwmQpfLXY89L4f
    w0x0VjobXcYjsvvOmIbPCyl+P3K7HS4Pcnl6Nk8FLWgrG3xXPB7bvwTnXvBXhpquC2RLlM
    PDEZcdwV4kJbEmZfOEDj65v1INTNHuc30+vhvtpk7PsGSD02K/+mginhz71Q
X-ME-Proxy: <xmx:SdYSazS0MIrkiAhp13tntsWP9vjhAFLNbNG-pgK7Lwln0w3QUUjUdQ>
    <xmx:SdYSa7rt9DpEqtwiSsPUyubnujNzCoIhv9ttiNLR_rGpnlsXv5HUUw>
    <xmx:SdYSa1zV56X1h0cyKaQIcjhW12zsieatV-22dKoGIEpt_l6j6AsVTA>
    <xmx:SdYSawKKCdT0VAXu9RDA_UXvVdgaCU9g4FZbfrte2ZKZbI7uo5zCPQ>
    <xmx:SdYSa17m2tYa2-dzLpCi4A0Uszoo0Hekv7fJQ7KU7T-VGRkcO1cYxO7n>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 10:03:36 -0500 (EST)
Date: Fri, 4 Dec 2026 08:03:33 -0700
From: Alex Williamson <alex@shazbot.org>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: kvm@vger.kernel.org, alex@shazbot.org
Subject: Re: [PATCH v7] vfio/pci: expose ACPI _ROM through a device region
Message-ID: <20261204080333.58dfbe2c@shazbot.org>
In-Reply-To: <e0ca997750e9064ac6e17e2a7cbe957afed27ab1.1796383014.git.mst@redhat.com>
References: <e0ca997750e9064ac6e17e2a7cbe957afed27ab1.1796383014.git.mst@redhat.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 4 Dec 2026 06:19:54 -0500
"Michael S. Tsirkin" <mst@redhat.com> wrote:

> Some GPUs provide their option ROM through the ACPI _ROM method.
> According to the spec, _ROM, if present, must supercede the
> PCI ROM BAR, but VFIO currently provides no means to access its
> contents.
> 
> Let's report it through a new VFIO_REGION_TYPE_ACPI subtype:
> VFIO_REGION_SUBTYPE_ACPI_ROM.
> 
> Note that _ROM size is not provided by the firmware and has to be parsed
> from the image. Let's leave this to userspace.

Nak.  This doesn't align with existing semantics that define other zero
sized regions as not present.  It also makes it non-deterministic which
region a user is trying to access based on offset.  The fixed region
spacing is implementation, not API.  The API is to use region offset
and size from the region-info ioctl.  We'll eventually be more densely
packing regions to account for BARs and device memory that exceed the
current 40 bit segmentation.  Thanks,

Alex
