Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297828;
	b=jVbR7W1/H9wSox/jN29yHfpFCeICQXHEfnHXR5x2xUEl4MxVEzRw75sCpHydx9w9cgN8
	 cWsXx1WHPmW0Geu7CWsDamfA1wnLZpFUwPkckhSqTWmkqCbNShqsbgJ/cB1bSYcu6E08Q
	 bGXCbLFgeZfqQ/kNlZrFVnnkIoXQ7g/H/FFoG0EGi9NduOz5Vu88VBsgebGQ88/2U922f
	 qaeCeKk1y/6i5bH2E2uszYz4SSKfOgWoOg8BACk3uhX/dhyjvdnqdhHxpjg6HNUxFzQBb
	 Hq2ne4kxT6LTfUn2K3j7DlR1RN+wwHJxIfvShV1f+FNE2Rrfv/5pqpZqSmVuu02Csyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297828;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Vcru66dAnMUKqGG2HBM0gACJesoR6cYeChTkF25uA08=;
	b=C/5s62A2g4dwI+yNppH906vYkMh7UNxZSZNVgNgCgQRJSKAU2wQ+esTI3jQhL19DaU9h
	 vBqmWZRhs17hfi5WASMVNIVeRQ1zp4eyqZs8zNB/W4Pd0nCzR99REvE/YEPd8f5ahEEGs
	 1CNZi7jUUzICwGtReZMWKcAuhC9nYR7V7Pc4egj5aRq6G4k2Sqyse7iA+551FcFW5SvUI
	 d3T9ljH9EbZuldrrziu5ypRYozv/eQoc5LgXRMMWhUy1L41rJgfNkGXTcf2gomteZ1hRA
	 rmCbjgWosr2ZERX29bd0hpBfQmY0U7xi+DGe232gtuec+vcoNLuRHKllWkrY30WYrXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RTh08kdd;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SZHW0gMF;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15265606A322
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 11:37:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15265606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RTh08kdd;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SZHW0gMF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796297827;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Vcru66dAnMUKqGG2HBM0gACJesoR6cYeChTkF25uA08=;
	b=RTh08kddMvRlvhX31hsUvy4WlwNxGzwZR8s6u71+KDJU2uY0dk8ONdVXoFIJEj5U9oOwnM
	7ScP9T/Q2Yr6RfrfCBOvebFcZ4QMafZz2lYvFEuIvOFVd/hJJuD9eBXQKhOD7mLKuGxVeJ
	COQgVj1yNGO2wOiHksiflmBjdEnvfFA=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-349-aCEOpSimOwSISmFu5prv7g-1; Thu, 3 Dec 2026 11:37:05 +0000
X-MC-Unique: aCEOpSimOwSISmFu5prv7g-1
X-Mimecast-MFC-AGG-ID: aCEOpSimOwSISmFu5prv7g_1796297824
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so118409345e9.0
        for <kvm@vger.kernel.org>; Thu, 03 Dec 2026 03:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796297824; x=1796902624; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vcru66dAnMUKqGG2HBM0gACJesoR6cYeChTkF25uA08=;
        b=SZHW0gMFSgw7TrjR/jbUALryKGNFuLcH1gafVqChzsRoS032GTr6qaTzlLkbhSQQDZ
         5Ed7m1lYWd6EzrMo2kQcoA2od3+45vhsA2OeyfYjl6wFknv6w1OLbMhRvjuI4xrmNfSD
         wrkl/U7/JZvH4jbO3h6BQ9Yq8ueHNR+rb42BLOAFiORf0ckUdJweY//rFbNYxjBa0Mtd
         aggt5oCz21RrraUxz4Vu1s7qFk0CjW9jMfN0ndjb7v8dgx5CFKr/xefbR5xFcVOXflCc
         K5yypjwxcEj3A4ACqceMPBK4AgzZEbyWHQQVEzVAvVNmsHq7OUbAmgZ6FIxXZ0vvfc1j
         OQ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796297824; x=1796902624;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vcru66dAnMUKqGG2HBM0gACJesoR6cYeChTkF25uA08=;
        b=L+sxQD0Lq7O7RnoeEh89NHPemzJWE0gu/8y3Y5jDlM6aqdpSRGWW+RnDxrxgQnAL93
         JO1jnvR/FaMsQnXdRbuYgQlFoTzfS4vLYVr/t/J5tZmoId5OG6FF0byKCa5y4HQ6BSzP
         6+anK2Ov+XnMA1cgDB2N5uCItMpv/Y5vvi3wnyE+X+aSj6avyEUKM65wsahKXfQxiiAT
         eFkZTrIRAqZYGfOcbL2EPK0nMF0W1L013i8rCOP2rcuWifPyRPjTP+BIznzfqh+sGRyl
         iq+Nd6R+gqr/oYzLszFPs+4LTJmwrtzLEk1Aich/mVmXfE+rLroTix/ABee8vFcpxim9
         vffQ==
X-Forwarded-Encrypted: i=1; AL+hErFIE06yL7yMQ7qvbK6Rg1Oe9b496iu45miYWRHx37cnMSdPsSHllHthDge+K8//COjcMWQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NqqRCO8fnPXQgoRrhae1ChYL8lVqIdDtcfMAHCnKzHGdOfzoZ
	p1GpzYyAvOuBA80E4m4/K4/JGomOznXDWxz+GJEiQsB9HyegfeYE5fqAIYEsM3croQqjqKNZfle
	Q+F6BLSb2dtOHHEymNvRZJ3tHGju5Xtewl0FFMV5Qq7VxO1/G7hS3SQ==
X-Gm-Gg: AZFdTZfAbuar+fwdTYl++KJglO8A+tENFPPagJg9eHW8P3R62zJLMQLoSSCOYy7IhkF
	cjPm122xNDTxt5nQDymmR9t3nBKWxQRU2Qk9Cz9XA7BBa1LIDciNfhR5D4ncJFa9hcoGMSHF2zt
	7mgfHxHmUyIdgshT2IJS6tD2DJ3wrnSYfWrtFdGHwj7zx5uTE5YO7D2vqAtVd8tuW7LllC4q5L+
	8jiYBUJVfrimAfiDIgAmjktWbBQxdbc5y9Q4pX5czpjAPUwG+81tjYhaHL3HkrlFwgGIcH21paE
	2PBrZScijb3V2vDQGR0yyF1am91NztOJ/nwa6Gt674ELbOkKztbGlLfb8NPQRmMVVAhoHjF2DL4
	ZGUnCun9XTEESHtd7GSylxcGuNW2J7jeUErwrT0iLuA==
X-Received: by 2002:adf:ee47:0:b0:4aa:5396:a792 with SMTP id ffacd0b85a97d-4abb514608bmr65859515f8f.23.1796297824056;
        Thu, 03 Dec 2026 03:37:04 -0800 (PST)
X-Received: by 2002:adf:ee47:0:b0:4aa:5396:a792 with SMTP id ffacd0b85a97d-4abb514608bmr65859464f8f.23.1796297823555;
        Thu, 03 Dec 2026 03:37:03 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b33a596f9csm49534321f8f.12.2026.12.03.03.37.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:37:02 -0800 (PST)
Date: Thu, 3 Dec 2026 06:37:00 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Dongli Zhang <dongli.zhang@oracle.com>
Cc: fadouse@pm.me, Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Linfeng Sun <linfeng.sun.dev@gmail.com>,
	Fang Xieyan <fangxy@xiaopeng.com>, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] vhost: mask the in-order used-ring log cursor
Message-ID: <20261203063642-mutt-send-email-mst@kernel.org>
References: <20261122-b4-06-vhost-in-order-log-oob-v1-35efdba8fbab-v1-1-fc1253d60351@pm.me>
 <20261203035348-mutt-send-email-mst@kernel.org>
 <7b0f7feb-75d0-4041-9660-3b53b6c177ec@oracle.com>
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
In-Reply-To: <7b0f7feb-75d0-4041-9660-3b53b6c177ec@oracle.com>

On Thu, Dec 03, 2026 at 12:59:58AM -0800, Dongli Zhang wrote:
> > vhost: reject used ring batches larger than the ring
> > 
> > 
> > is in stable now, and seems to be the most comprehensive way to address
> > this class of issues.
> > 
> You meant mainline tree instead of stable?
> 
> Thank you very much!
> 
> Dongli Zhang

No, I mean stable.

-- 
MST
