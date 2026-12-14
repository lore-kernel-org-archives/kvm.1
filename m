Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288767;
	b=3eA/mXZ1FMmmAruciHxxlLdPwUgLlaJEODbBGl3sO8H+Vqg1UsMa0M2lck3FVpJdx2xJ
	 84h//ispWOcwVOUfiUWKVKqM6t91yL5aBVomlFO6XOxl9L8NyPcsgqWvgTUFDMLvxRRAo
	 6IIRN5lE/1txGgBOH2MUadAKnygXCD7j/l4x0j4vG7ZcJOO4C8xWhPpvCt0g/XY2viei1
	 O6lBzTMDzVl8f/i1ub8oXhYAajntT1ogNCPFkWgtx05GVwdKAjlUvTg44DxyaUfai6ezb
	 bxgF23qzMW2mCauLlk70CGBIspmQJG2+JMTHjZPjElkXGZvJtddnFME6O8x2Dbsp/8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=kygFu0D0dd8un+aEaYxgKzeOSQD9/htHIUF2XTuzp6c=;
	b=OLbqzuNJyq2cgoOte5QCBJBNGFr96CF/m2U/OHVzCZnF+QVUMLcGw//zy9P+0D8u708Q
	 uKdUb7w6evTp67gNlBaCeS1kV/E4pp4lYjgAQRFwq9oYjeXGNrtRvdjDiOhcuXJRLdLyk
	 wJ3hgYUvhlqlSqmPH7XfyupXthUXvebMCsotVTK1w6WKlaOkT9ljFCNTvI8Sw3Ug5JaAh
	 1I+/gU/Al9xrzXoXrjzZQUP3QZ6AcqU8V7rJ274QR2l6P9PUVwiq2Ci1R18F8zSynoOlh
	 YRmH3F4Nm4K+SX7uBT0NW97dPqAYFaSVLtqh7qQkmSsQtk6JisksbI0PaC+D6I1Y81w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IGKUYiyx;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E5AF606A31D
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 22:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E5AF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IGKUYiyx
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso30057a12.0
        for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 14:52:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797288766; x=1797893566; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kygFu0D0dd8un+aEaYxgKzeOSQD9/htHIUF2XTuzp6c=;
        b=IGKUYiyxVcqAYeRvgF6P4DK4Gos8lvSEIaRM+GB+lDNAI78AQOFNEp6LsrxCVWu2Tz
         N10Kq91qF2M+pwqxEHmzOfHhPK0eH5XoY8seCXj0bMSR2x6MMmynCJxNWzLvOhTqkz2p
         430Q/o0t0O57dkHiseGxFpwDNrDV8Z6GqkTtNpBFe7hLhv9xcWIIv/fsDAhtnXazrgkB
         RtJGeCRfIVcq0J0WsAz/zzkvatXDQpDzkAAZsXga7PpIAJTlN9n3Qt+rpDH+4szYqQc8
         iMmHmx5vyjVuk898SNOU3z1yEZX1nemv4tYKCwmOsQhujxF81F/RIpW3kuV/6fd5EDcV
         ZA6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288766; x=1797893566;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kygFu0D0dd8un+aEaYxgKzeOSQD9/htHIUF2XTuzp6c=;
        b=1Zl05Ze4xuI+XPTfFgdOrUV3qxX0VF4J7USNXaltyjg6n+OlQQkok++Kqi0Eqfxxj6
         V1z8w5t46eICLwt6ItkWWV2Cv3Ih386clIhRxBhBSD2Y5BWA2kuhEM5cAu4FnTw7KKDk
         tbgQokFyw3K3PbjfBt/BAyd/Yrh9coib8rV1q3Qzm6UQvfErJR6CwIz8Xy+ycjaOhg6O
         iG4Vm3BVH+3ETdVhRd4J/wz4WEtuBjOBUoyd7tcJtKN3XuRcAlrCJyBdA6F4uVYVWoyT
         HASqUKsM6pvlhNqcnY0oj2NGzA5DpWE6v+Qahy3Q8I9qU7R3mi0oEt17YvTa2Vu9OcHs
         ZyjQ==
X-Forwarded-Encrypted: i=1; AL+hErHn1FAqWmV99qORdLvEj24I8PoNDNNrp//UPkLjkMap8xdcumH8TCCuz2/dq9St/5nWCes=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFKfZaHxcv8IAsdrm2uD1S9iHR7sEimDPrc0DjE1XwsiCgyluI
	4BSojdFPJ8cOaGVEgvucCUZbbnrSTB2Y8QiPbyQtZGs7Jyo8kIxHRVbIh2QV/4FbVU0=
X-Gm-Gg: AZFdTZcLbv1rnj1/sPRdtftINGA5BXDIjMo9E0lyIdpcWJrIh0sF+kyvXAiIVTa9Nli
	s6ZVIDaMEzdxEsh3knr09ZDBDQgp3eYGYqyVwrL9XaQ/a59s+SEmRYIK6HQ2++plOnKBILQiQo+
	zJwtujWVFcg/AU9oA0hSliJFuIbUJZSqxDyXMPdAQgwQ6MpIXTC9RkJdZikQdXvd2PcSW/DKevl
	CjkDloZWWJPgkYIlVpWeTV08T8BHHFdPx1ZZmNrgFbqbBs4BmCMj5WxWn1mF4+lbW2M6CZQ3o5R
	8g7HrTyh7VDBQROtqupjRuNZKfx7hfDvNDYxyEWzU5eFwldRuC0Q5CZknvZIFoj9ZCFd8CD1lYE
	egnkYyybZTtYnql9xy4l3XICTWyQUTX43ETelLasJ/QP6Mk8N9zzt7NUbKh1Z3dhnBhmmWUFZ4y
	8TNkpSdMHozm825Y8B1/JCQvn1c7aQ616vLZmh5YFDWDy1IUXWNdh9jbeWjanVpMbwxkzlt+qV8
	D5opxWWA1NiyuNO7BCSLxJIdyOD5D1+31PNkiWJqAcWlSg3UbvlveEF/7rDJm46l5IZUVrYX+nN
	xw4tp+WqUd0OHSCTcmnoo5L0U7fTf8cN
X-Received: by 2002:a17:90b:4d02:b0:3ac:bfa7:b079 with SMTP id 98e67ed59e1d1-3b8e9d2cc31mr6057744a91.7.1797288766298;
        Mon, 14 Dec 2026 14:52:46 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:6523:4b9e:279c:9993])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef61c20871sm34508b3a.44.2026.12.14.14.52.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:52:45 -0800 (PST)
Date: Mon, 14 Dec 2026 16:52:43 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Kohei Enju <enju.kohei@fujitsu.com>
Cc: berrange@redhat.com, kchamart@redhat.com,
	pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
	mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com,
	eblake@redhat.com, armbru@redhat.com, lorenzo.pieralisi@linaro.org,
	gshan@redhat.com, michael.roth@amd.com, qemu-devel@nongnu.org,
	qemu-arm@nongnu.org, kvm@vger.kernel.org
Subject: Re: [PATCH v7 14/24] target/arm/cpu: Don't adjust virtual counter
 for Realms
Message-ID: <ayBzO9oCSva6HRfY@p14s>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
 <20261209201627.358877-15-mathieu.poirier@linaro.org>
 <axouo0DNujlCJTQ5@FCCLS0092175.localdomain>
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
In-Reply-To: <axouo0DNujlCJTQ5@FCCLS0092175.localdomain>

Hi,

On Thu, Dec 10, 2026 at 01:50:51PM +0900, Kohei Enju wrote:
> Hi Mathieu,
> 
> On 12/09 14:16, Mathieu Poirier wrote:
> > [...]
> > diff --git a/target/arm/kvm.c b/target/arm/kvm.c
> > index 572d0e294b1c..a292e6e96f87 100644
> > --- a/target/arm/kvm.c
> > +++ b/target/arm/kvm.c
> > @@ -584,7 +584,22 @@ static bool kvm_no_adjvtime_get(Object *obj, Error **errp)
> >  
> >  static void kvm_no_adjvtime_set(Object *obj, bool value, Error **errp)
> >  {
> > -    ARM_CPU(obj)->kvm_adjvtime = !value;
> > +    MachineState *ms = MACHINE(qdev_get_machine());
> > +
> > +    if (!ms->cgs) {
> > +        ARM_CPU(obj)->kvm_adjvtime = !value;
> > +    }
> > +
> > +    /*
> > +     * Management of KVM_REG_ARM_TIMER_CNT is done by the RMM, no need
> > +     * to take care of it.
> > +     */
> > +    if (!value) {
> 
> Should this be else if (!value)? As written, setting kvm-no-adjvtime=off
> without CGS enables the adjustment but still reports that it is being
> disabled.

You are correct, I am missing a `return` statement in the first if() statement.

> 
> Thanks,
> Kohei
> 
> > +        error_report("Adjustement of the virtual counter is "
> > +                     "incompatible with '--object rme-guest', disabling.");
> > +    }
> > +
> > +    return;
> >  }
