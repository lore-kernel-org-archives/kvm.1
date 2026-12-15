Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338476;
	b=gu+slz4zns8A8bU5Zark0mWs6uA651HxfZZ281PeBD8Xljw1AkY7iRAFcTZzYv4GYNLf
	 woD0IjQ1PswJ2b0MDodBMKB2DnLtvQeHcEqINoYEsb3jngpz0xcJvA3JJ2Wg02sjqQhNC
	 rEt3ZVsiWAW8YP0C4UAU/WJkHqqSR98NA1Z2LVJ0yJRtnL36VRAOHWzR5UB4+b8lH5JSD
	 ZqgrQQ3G+vgDzpMIVjq/1DPkVKZ6jSacG2IV+xkOPvuC7Xnyu6FkLMdn5yTp3jzieGWR3
	 HNxrHAVpAr59FzVScf8C3PfNktzdLkxiff2g6Xw+fNpkDGZGetIh0URbKd1jqYw2Ecg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:User-Agent:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JHaXjfdmjyV72B1brH2kZvUTSuDyjFlFQ0kvGsDA1Eg=;
	b=SaMWM6cA25uRmjdcpidhfZeaPjUKiUtbhF8r6NHJtB42oBbVv72p/sxagisYzNvjh8GZ
	 4/i+p0O1tSRG4DpCR2p9VMw7xCenR6tj11CpoCZgPieG2x8tZsKOYUzfuQpRCD2SeJWYi
	 fETg6nbL+y3XVkqZmRK8QsxEv+Sy9wfnd5P2f5E44WbvASlI/favVs/PnfkyoGXNI6Bw9
	 tz9bmeqPQDvJv/Sot1W13Ewxq6mCW11NaQL5AgmxsZkaVWYUHPb+X62M83PyWeZLzRbhG
	 8FjRSExogNth4Ocq0U2/Q+EdtzgI62wnJpRejS10+Y5SuRtk8AYinxutBaj6hUa5X9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OalqYnSL;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F3F5606A31F
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 12:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F3F5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OalqYnSL
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so461975f8f.2
        for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 04:41:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797338475; x=1797943275; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JHaXjfdmjyV72B1brH2kZvUTSuDyjFlFQ0kvGsDA1Eg=;
        b=OalqYnSLgmkhJJpmCCsPKHgsDDFS3O5QhKSCPuIKTr/1fnP0oCX9n0nSR3WX2PHs0U
         +Y97wEWI2aoggYu4pFU9/QRtbfwYBCzHwIphESeCN2RLBjcfgehray58I5RLEU7vHBfz
         YPrvxQwsJznYX395EyvyVNQnOkSZssY5qdmVL7ZJwaxduFyT1aKjvGXWm55QaQxOvG6+
         7RlTskUS0iK3tES9fWmPUmbne8NHch8HUmVQsa9w3zO9Z5/HN7YS5S1SdffH/WMcbetD
         57lUCdLRKUYGv1s7hjywVMzxzFSqrTn+eAm/mJpKIRwqf3rY/2RpizY31QcrSqNS16Ct
         A8NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338475; x=1797943275;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JHaXjfdmjyV72B1brH2kZvUTSuDyjFlFQ0kvGsDA1Eg=;
        b=nPcSxTPhsxQ76hE3rFLL1WisC09ZVF4w4+sSgyRH58qACGb/pVr7NO2EQk6/Hdx277
         5YmHBvU1brkQgB23fn8kaHWfPDMv6OH6fxRvA7nksQYmY0SKCAk1Cz9ymYzFkt/GuOr9
         iVI/lNbVfdqNjmH3kIs2jq984Kvq7Tx+ASgqtZXrMcpfWU/TZNjcpkNALu1+ZFZ1v5JS
         ngQxuU2w10LRfuf7+Kdbzwhs35+V4qzdtM9SF7hDh747TMqMQGITJBW4PjjIe7/BilCH
         /eaPAr4o4PRlmgPGi9x32cwfRqV5rpES7SyCbCdtYE+JwZt9vi6gLkx10wG9nwkjs0Lc
         DUPg==
X-Forwarded-Encrypted: i=1; AL+hErEkgZdEy/ZTZs+P2gNvyZMAQOAS07tprIQVtEdQeM/ZbHA6zBcd70SzhPyo1xjJgwf3z0c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIe0lv4x8Q1CRJXgRyQ2uvsMPDzhiZmG7QNzG0OaBH11xe1AIv
	WTXAZGGydUqlgdJS12+dZ4ilmFIf/pIHA/XO6IUsNzFIDHfTwTMI9nK3+Y2t8DX0jpA=
X-Gm-Gg: AZFdTZeGOLpostm/I0iEaNhdxSDnPOEOjkgyuWzb3VIe/N2YfBGevSWocz9YgGoGvoF
	Zo2HKWDv5cClheGY0M2rC53c5wVSWpAJeyREx9V3fNSaod8Kz5Id9mXSRW0HJqriSDpHRR3mBO3
	AmY3U0bo82rT2wGtZZbaELWuc3D/0x3XK0dOTkW2CRRwO61KvKWyhhFas3IZu36lNDVjll9Mnix
	8wuuZGO7yXTcXUo0fYRddNhfcN/skKocKWXDd+jZUsiC4sCfO3ypqAkA4qki9rDIwzgA9i3zWEE
	5FhE0ESKA8J7VhsY+opAtQTkpj4hgOSuaC6ztkYIarip+FLH3MxiAlnq+vHRlwXiP1BtVWMi+zO
	mNJlobv/tjaHyyC3r7OM2PL64Yb/ak0sk2Z8B1M2Ar3RJfNA5iHnlzypUPRx1QPO5492rscVxkp
	yRVu817ZHRNPTt0CbKQcwLu9EoGca+YWP4POTp4r78fLw8g6BWMYVY6NqZMUDmQ+m9GVmbro9Gs
	6t+rAILvjgrBvT3zP0X6SE7OxSB1KxKd0Yef6dPMFVh96uxQwQ/nGQ82Nw57daSjcjCrVLMKqZx
	ctdL/YWNzt3JXwGLSTWoYCdlHWK32l96/WeIPyiNitTwUd2xJ47Kw0vGl85xsIogelVXUtw=
X-Received: by 2002:a05:6000:40c8:b0:4a9:760f:1824 with SMTP id ffacd0b85a97d-4e92496e138mr3450582f8f.21.1797338474665;
        Tue, 15 Dec 2026 04:41:14 -0800 (PST)
Received: from draig.lan ([185.124.0.158])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f29591fsm3514988f8f.54.2026.12.15.04.41.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:41:13 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
	by draig.lan (Postfix) with ESMTP id B8E735F819;
	Tue, 15 Dec 2026 12:41:12 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Bjoern Walk <bwalk@linux.ibm.com>
Cc: qemu-devel@nongnu.org,  Steffen Eiden <seiden@linux.ibm.com>,  Andreas
 Grapentin <gra@linux.ibm.com>,  Paolo Bonzini <pbonzini@redhat.com>,
  kvm@vger.kernel.org (open list:Overall KVM CPUs)
Subject: Re: [RFC Patch 2/8] kvm: Add header dependency in system/kvm.h
 explicitly
In-Reply-To: <20261109171036.3806884-3-bwalk@linux.ibm.com> (Bjoern Walk's
	message of "Mon, 9 Nov 2026 18:10:28 +0100")
References: <20261109171036.3806884-1-bwalk@linux.ibm.com>
	<20261109171036.3806884-3-bwalk@linux.ibm.com>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Tue, 15 Dec 2026 12:41:12 +0000
Message-ID: <875wwuiumv.fsf@draig.linaro.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Bjoern Walk <bwalk@linux.ibm.com> writes:

> The target-specific code in system/kvm.h requires definitions from
> hw/core/cpu.h (technichally exec/vaddr.h for `vaddr` and qemu/queue.h
> for QTAILQ_ENTRY).

"technically"

but this does raise an interesting question of why not include the vaddr
and queue deps in directly? Looking at hw/core/cpu.h I can see there are
some stale includes there and I worry about including cpu.h for side-effects
even if its unlikely the vaddr and QTAILQ requirements would get
dropped.

>
> Add the dependency explicitly to avoid headaches with unknown type names
> later on.
>
> Signed-off-by: Bjoern Walk <bwalk@linux.ibm.com>
> ---
>  include/system/kvm.h | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/include/system/kvm.h b/include/system/kvm.h
> index 26d55cc6..5d7c0f98 100644
> --- a/include/system/kvm.h
> +++ b/include/system/kvm.h
> @@ -222,6 +222,7 @@ void kvm_irqchip_change_notify(void);
>=20=20
>  #ifdef COMPILING_PER_TARGET
>  #include "cpu.h"
> +#include "hw/core/cpu.h"
>=20=20
>  /**
>   * kvm_update_guest_debug(): ensure KVM debug structures updated

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro
