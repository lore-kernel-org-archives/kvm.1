Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.182.54.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549195;
	b=1KavN/7rSjzNzKLYiEhonjCAy2KuoYC0L7rginQEM26VJ4w5tusJSZyXMZRW+aK2lruk
	 aQHqO3a/ctUws1HKCgrcS5yUpik2UTRtP5Vvm/bCwlnqjCT2JB7ui0y3rQYu/+EzvNdfy
	 RCCc79W8MXHwKwzrfWA0fJF91IeUMXLK6zmWpUx4G1ry1Xs2WmeIsUXmpaKEyJfxH8M9u
	 h4p9+CWNDdMsZ7TiAsJ8YuPQuPAsCNMHvPEI2OmeBfTNmMNTDb7XBO7fOvssc+KheaO/Y
	 VjP+uP7qt02BM13lzIVlezyQVEqBqcrE6vUoMgqlczjCEHR97CvMHDubg2dfJMnkNnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549195;
	h=DMARC-Filter:DKIM-Signature:Received:X-EA-Auth:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=OUkc9k92nJBh0lpfJ94FsWbVtcZrzcOlHBBHwTLLcYM=;
	b=A3fHflTng89SaSaWta8bWvIa/xcXhNF8kkbJNiU6gyiZFOEOZdhq/4nXrVgRq6sR1Mcj
	 i1MFz17ehk3DBMD7T2bgNWDS930c6nx3v4QEPOQqFwz7RcTW9rvUAJyBCF/dStmbjm57U
	 fcNUdeMQF6zGHluLrVt8VAcHyClghC+Jvk8+BPCsm19DbC7ZfM2U9CMd02+EVKeL41cyG
	 RZYUCvv4OSziUIczoFN/rgalFnL8cIY9hLZ5XlQS8hINdvsJLwIR1nAy2px7+l3ib0Pvd
	 9ci2kEAqnKpenKivvqzFvuomm7E4f/PHI+VlE421sm3Bp7/7Qz/RzoJCN0bBN5Shu/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailo.com;
	spf=pass smtp.mailfrom=mailo.com;
	dkim=pass header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=AGQ2pJ2z;
	arc=none smtp.remote-ip=213.182.54.15
Received: from mailo.com (msg-4.mailo.com [213.182.54.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F378606A335
	for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 12:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F378606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mailo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=AGQ2pJ2z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
	t=1798549171; bh=OUkc9k92nJBh0lpfJ94FsWbVtcZrzcOlHBBHwTLLcYM=;
	h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	b=AGQ2pJ2zbr/NDEcG6DB6A6hPmTmiUd47CR7zuh+v2g2RNbGYxdJRV8ibSwynl3C70
	 Xe1oacVs/iP/Hg2NBLr+Bd+f7c1SLI3S+4YJKJDUi3oyl3UkBbZ+UzA4Io9/Ja82As
	 Msem0OghRXFgr5aOowngp4ThMLXutAZ4IF8dPUZI=
Received: by be1-4.in.mailobj.net [192.168.91.14] with ESMTP
	via ip-206.mailobj.net [213.182.55.206]
	Tue, 29 Dec 2026 13:59:31 +0100 (CET)
X-EA-Auth: r5KyJJlZL3TOwwvJNbqfI2NnmMLPV+Z81ISXEgJHLsiQAjNfpu27pZ+KdZMi6HJyM8TBlKRN7A4a+dMYI1WVxKv0RxushbRt
Message-ID: <968d1cee-7b4d-4086-bc86-c555c0d78aaf@mailo.com>
Date: Tue, 29 Dec 2026 13:59:30 +0100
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
Subject: Re: [PATCH] docs: Clarify 'query-kvm' deprecation release
Content-Language: en-US
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 devel@lists.libvirt.org, =?UTF-8?Q?Daniel_P_=2E_Berrang=C3=A9?=
 <berrange@redhat.com>, Markus Armbruster <armbru@redhat.com>,
 kvm@vger.kernel.org
References: <20261018230305.6239-1-philmd@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>
In-Reply-To: <20261018230305.6239-1-philmd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Markus,

On 19/10/26 01:03, Philippe Mathieu-DaudÃ© wrote:
> 'query-kvm' was deprecated in commit 824141dcf48, merged after
> the v11.1.0 release. Correct to prevent too early removal.
> 
> Fixes: 824141dcf48 ("hw/core: Deprecate query-kvm")

This (reviewed) patch probably slipped through the cracks ;)

> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> ---
>   docs/about/deprecated.rst | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/docs/about/deprecated.rst b/docs/about/deprecated.rst
> index ccbc4219497..2507a86d1ee 100644
> --- a/docs/about/deprecated.rst
> +++ b/docs/about/deprecated.rst
> @@ -168,7 +168,7 @@ Use ``job-dismiss`` instead.
>   
>   Use ``job-finalize`` instead.
>   
> -``query-kvm`` (since 11.0)
> +``query-kvm`` (since 11.1)
>   ''''''''''''''''''''''''''
>   
>   Use ``query-accelerators`` instead.



