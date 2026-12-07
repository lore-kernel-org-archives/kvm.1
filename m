Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660110;
	b=vuh+Ssoat3l/MoRnsCkP8E6YQQcU4XAqq+T3E+OuyJSQj4bkq2uZ8Fz4qACFSXD1ydag
	 gmxgm8TYvhl3xmPWWD+cznfUn9imko/xugaoY6Q1FpqAf2M0vObfscoMvmPAelyh9wyv0
	 aj6CNBf1spaNypz2ofaNKzRIQZV8SjRgoTmyPHqoQ4+Q4bWy7eZYmWPwWTqCPqEilYki7
	 Q8ThGSFdIkJnhl2HX0boDHh9ZVc1gRBlN4u1i4jNjF8xmpvn4fozv1GsM8hSpAJ/epGtU
	 PnMz1vIgjVcd6qcnHYPwct4pa/G465lbk0pjFY1I329zcLZa3zJ5FzgxOPBQ7tSiqGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jKTLCgyPVw32WoQn1Ely4IIzoY6BHGBzLDBrAmNxTH8=;
	b=vIX2drHSzd+EwTMjBQDHEfKSu9nYumIJhAiMpFja09mqSdzJzggm3QzkppUfV8UiU9o8
	 DYr8NlnKBzz0SMAZKLdwfF1+SXNOI6KL3UYc6Txiw+TASBwGqGvdWIlL5AeqScZnTZUxl
	 M/tJ1BRNHkGBYhVTky+aXm2p0j4I8Xj1WsMz5fakxkQGfqtKTVe6elrTGN5jWhjHuIpCO
	 qAZUKR3oXVFc4zLYT178Ka8pCnJ34b+1jclWN14stsxDNrpIZvKk1C6waS3rKAuXzoX4e
	 Mg76/MCdfV9vpv4Jec8joS/guqR57HP+BKt9EmlbRnNePfYs4WSEXmdewvFvU8BrtmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=BgP3+oP0;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF17D606A683
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 16:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF17D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=BgP3+oP0
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-92123971d1bso33069456d6.1
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 08:15:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796660109; x=1797264909; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jKTLCgyPVw32WoQn1Ely4IIzoY6BHGBzLDBrAmNxTH8=;
        b=BgP3+oP0GENjUqjqaTKc+skJI0UCg09bF5KXkKD6f+W2vjLklNYX8uNyVnWGz4gbgm
         aL8b3qMMD36eGqe+ycz8y2YORra/B9nu+cMplJtQdTvaZSFjKpc/3PCrqxRaWOcPlF6v
         5airbn5GjGnaKb/jAd7yyz/vTl2UXWATGWY1iRukwimTXeT0EODyGyi5Ze03vk9KQ2p+
         abbkYhw9zOiqdc6JSSuOI7YBWBJJ6iamhd2DrOaSd0xlFTOLp7KKqeeZEV+zYv5kEJ5N
         Px0clS+TBKOhPuWB0XYsM6TaNGlZ62ZOG8CnKAtuhYINKa5FGp0J+LkYIC5RZez71voy
         mTUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660109; x=1797264909;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jKTLCgyPVw32WoQn1Ely4IIzoY6BHGBzLDBrAmNxTH8=;
        b=HTmswRCQ55om6kQI4XEw7nFW2zbtlxKowUn/pD/Fhql/ZWHQ8Ignqmxdm9imJG/jc5
         sutazNMp/LmiHyQtGdHYaUAAMfPYEpul22lvqyL1Vu6xIdYbVB2Q1s/dLHJJ7PhcbpUt
         siB0X/NFNEP9nBihc99MlwnkYQQn+OTZ8d3vRioBI/8dw+NGDN393+tjBeKD9CUUvJAi
         Sx2D+47nmmDyq6j2yWcHd9OPp0NwhOh299kzOBHIMuXNDAOpOHMrzFQ5H8MPasFT56qZ
         x4ZLdepb1zUmTrDV9Ydf+DFiz6vZOTRy8ruGlih2mqS7GcJUTUGkOqnZ3rqN05CDcWvi
         veQQ==
X-Forwarded-Encrypted: i=1; AL+hErHpFpIHkcXjXu/7Oq2IL2Ont4lugvPRBpdgq6YiZ27bopiN8R/qYIZ8z+Su0ap3USAYK5k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzYnddBWo9kYPgDbzK0IVJTpHJWVliBSdUrSx9Ynnr98fYgGBd
	xqk/DI6p4O7fvCc89m2x8KpSV18uQHBywws81Va8eM2lnwceE9rPBwTl7jygShGPNxU=
X-Gm-Gg: AZFdTZd3eXYCp7yrrMVjuxNEvAl3x2F6dWc2Gp9mrdYjWalvb+qw0WrbQr52rehuhXp
	wApv3NTFgO9ax/Nb9Pt/B2FaVGi0zj/VGKNoSun1uLZFiDw3nQ8ZFpR3Xeyb7784Be7Z5DEu5IQ
	9pPfM67TlwRCOTTHvm5yCBEUCfOXZ9NEWa/mGClH5keRB3lq20vP7utu+IybDzS/u+F29l/2dod
	5E2Joe4RKvS+liddcigbiXUif4RyBuJrye9nu9DB/ke9Cf5r3iFQd3K8Af548W0LBYSmweBi5Ie
	SfWCbCo5GR2u2ybZmPxTffSf1mvTG21TT+hirYaIcyN5sQQZ91uHMfhRdWVtX/iwCS094u0UGWZ
	oidrpJ6WF2nb+9K/rGNhDEiw48GgfxwnXOTnupYIYK6BBKUgzDG9J/akryQb4LQvcresqtaOZLt
	T2adhv1fn8mLaEZWB/UU3UezZBqN6KMWqB/LWZyMxQyXGphWLjDSrCuuSZ2ekbLyJjCBy7mspzY
	ISQPohEoQ+NRe7viPhgScTKfPcrlPBlxAdXnLFeIPqWOvXyPQ7lw5dlUjPYris2mYCqjhYhtqXe
	mgQSGd4v8iZ/b6RBWQJTQXg=
X-Received: by 2002:ad4:5c4d:0:b0:921:de4a:f696 with SMTP id 6a1803df08f44-921e244f227mr169254056d6.10.1796660108438;
        Mon, 07 Dec 2026 08:15:08 -0800 (PST)
Received: from ziepe.ca ([130.41.10.206])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05a93b2sm91707636d6.38.2026.12.07.08.15.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:15:07 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xabMp-00000000M7u-1ILk;
	Mon, 07 Dec 2026 12:15:07 -0400
Date: Mon, 7 Dec 2026 12:15:07 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Jiri Pirko <jiri@resnulli.us>
Cc: Jarkko Sakkinen <jarkko@kernel.org>, linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org,
	x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org,
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org,
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com,
	drdeeglaze@gmail.com, James.Bottomley@hansenpartnership.com,
	aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com,
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com,
	ankita@nvidia.com, suzuki.poulose@arm.com, kas@kernel.org,
	rick.p.edgecombe@intel.com, elena.reshetova@intel.com,
	dave.hansen@linux.intel.com,
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com,
	zohar@linux.ibm.com, yeoreum.yun@arm.com, aneesh.kumar@kernel.org,
	dave.jiang@intel.com, nik.borisov@suse.com,
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 0/9] attestation: Add a common subsystem and TDX
 support
Message-ID: <20261207161507.GP1074888@ziepe.ca>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
 <axbYYhbOjmKKK_Ey@FV6GYCPJ69>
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
In-Reply-To: <axbYYhbOjmKKK_Ey@FV6GYCPJ69>

On Mon, Dec 07, 2026 at 05:02:30PM +0100, Jiri Pirko wrote:
> Sun, Dec 06, 2026 at 10:11:25PM +0100, jarkko@kernel.org wrote:
> >On Fri, Nov 13, 2026 at 05:08:29PM +0100, Jiri Pirko wrote:
> >> From: Jiri Pirko <jiri@nvidia.com>
> 
> [..]
> 
> >- event-log: firmware TCG2 log (base spec should use a generic TCG2
> >  name rather than 'ccel').
> 
> I renamed "ccel" format to "tcg-event-log"

I'm not sure this is fully best, tcg-event-log is a data format

but ccel/acpi/dtrm are who created the log, and userspace does need to
know that, I think.

Maybe tcg-event-logs is a new class and the format is the ccel ?

Jason
