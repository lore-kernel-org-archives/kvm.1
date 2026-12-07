Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659357;
	b=y8eblt8aVkPOjTvSBw1LEqQsG2yff1TDgwt5Um5sbJHrVk6hjeyWnQ9x5fgMqtmHPY0O
	 v9qC2TIJYU+6cM8IvsteCvYy9JXH/wxKEbqn0rAtQnyArRxOvht9UHC2ONbOtj1OzXAnf
	 S5n71e0JzC4hthjtS1ArEFpjvSpSY73U+qm+a9HnfKxQ3mhj4l9saZ3K6T2PMC1eghoph
	 uk5je/vAoR7FGiXipUcw4KCmhUk5CgZ2Suvz/tsUpIwWWjDtTLvHALk5aH3RaipTalqcN
	 2kZ5ijar2pmNfUwoKV3+c0Z3+jlbiJSdn6ygbNqfHCkTFyV69caLGtDBqfC0irScl+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=izkUWBla/OrLEjCHHasuhjtEt5siQtUNmagsiliWyDg=;
	b=2PuOdtxXi/9TZc95CiBwo+XAIkN0eLiiPLytlRTIWjcTpsZF96SwRGddt25cG/DFjLvI
	 OC7flRgY6kIi3pwHCXLc8/6VlJEHL6DUfqJNWBdcSN52ZkUtbRNjYhF1II4O+gBJJO2pt
	 xxkpSLz8JsxeJX4sICu4f5Sn6T7FLHY6X3aAnR3T4ncWCWFKCggzY2PYESIiMScrLXj0H
	 HWXyCylYO0dZ/Na7Tlb7VEweyZy6VMSOUryM6jWRzjvo0shr0zhAeX7vvxmbCb1afuZiY
	 9v5vPRSbCi9toK/pe7Z3XET+uFbD+lcE42Lc8dpHZKmcivHZomBuMmMyM86zLrDrIIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=e7qZjTi+;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A7E606A322
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 16:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5A7E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=e7qZjTi+
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so3946576e87.1
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 08:02:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796659355; x=1797264155; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=izkUWBla/OrLEjCHHasuhjtEt5siQtUNmagsiliWyDg=;
        b=e7qZjTi+2Iuigu53mLPXiQoHoU27/5LqwsPLE1iQNGHIJ8SgrMFsY3KW7LI2Gyp3ee
         CcVt+7vMTYJCrQ1RKkAVIBxMcZwVLRk3FV67W76leCKMlGLHYKUi4sviC4Zs5LXhsH4M
         HsFn1JY7PWuixDxdO8vFbTTyCODiklwbVanouaVYTQ/Sh4PYuNoc4NGCsrWWQHFWbTkp
         JEqPFCZQmlBG9xDK6RnURChRZnIsPuOmMlStk/WoiOTu0rPi6RyQ+tqaAi4ZMO1owv5m
         x8btoDgSV1OGHs7Dr6I9+RYnW0X0Tg+ANhHL59e74fcOnRI5m8XYjTQTiXseuNRUb2iQ
         LWbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659355; x=1797264155;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=izkUWBla/OrLEjCHHasuhjtEt5siQtUNmagsiliWyDg=;
        b=Q403GgvcUy6wgHl5nm2uz2DJpdNBmVYR0jZPAwTrnOthCM9S7hf0Wx66AXW7CcxDcV
         XPf86YrN2U7D7ttT5169n3JNhkcHVAuBAuaKvX0LYNLbOSUNqPWR62Nt7GWNkpE75fs+
         06eMbAw1wvV5BtqC33ZI8doWu0pLomiOM7L64mxZpG5gs6akvr/A+eYIbzlxc97ZIg2n
         N+JdMfLcscbM7Ch+8OTkHjn0L+7ia1lwcGZ3WnhyoevS0jRBD4tJFY7LkmxjIowDkvYS
         9BZZ64O5TlH3xUQZTSfH7QP5dGoGm1ibor65jojIA2aWjjQC/ev3xhM+a0IGO6POQ4et
         2XVw==
X-Forwarded-Encrypted: i=1; AL+hErG4xQN/zWV3RT/BBdwHDmUQlNsMgcSRjrwsh/QabH/GtY4hBYmUZCO874hzHxJEU8lfz6k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmd/xUjP3h6fsj213lzqJ8b7MoluEcvG58jtOjcp2Rkdijxtjc
	CbdUrFw21VxanMPiqkaB00gwFaAbWTvsHJvl0peg4uTbugSE4odg38ZMJsN2FVPhDcc=
X-Gm-Gg: AZFdTZcU4GgMDbiQRI5d4oy8MbtCyp148nPGSHmkf5IVUf+4QgkCwQ75DuYBpVcwRIa
	IBqHFAFAm7CxKhmRpLVDkHwduFTvZgWU9Hhfhl2oNrK8FX2hHKqjTbzY0PqWHV5cOvgPsCzDfa8
	6vK/+MbuO18rh7Dm1/pmts8iLNnaY2vlwECleFrhlY5pMuEdhS05DscILBRciYp4SFA4RUdldiI
	FM8CqpDJS6oeW6vD5gHM4bcLGSiocw3dupT+EDY1K6yBqEEYe0W6N4CJdzUSBXyb8aclcv5p7oQ
	8a2SZ3+5IC6yIsG7kN5jcDMEDpPj3EBlqVpR/5cAQhXQEK4qwt9gEIyisVoW43tfOoTAFw62tjZ
	irrk+BdL5l+wz4BkLN3Q5FTwwH6cOPzdO0PEbwjpnHnnIk7sfvKp6NE70O8APQlWW7GPHfPnMu0
	1lgFQL8w4gm5RD0bZ6nmgtaBYC27bIde2I0IxrY92NVcHub/WTp0rjdncUsB7ygoQZ8vWM+RAtb
	W54/JXBmMddGkkmxBXNzD7oSg2zRdiXto095j+cLD+2WOjY2/o776QWdQj0f2bxM/t/QSPbXs23
	mldFzth83Tyl4ALGXw2wtyEIob3ZJAdYweZi
X-Received: by 2002:a05:6512:308e:b0:5c3:a100:52f7 with SMTP id 2adb3069b0e04-5c3a100538bmr730786e87.48.1796659354908;
        Mon, 07 Dec 2026 08:02:34 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c393ac6e14sm1757398e87.77.2026.12.07.08.02.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:02:34 -0800 (PST)
Date: Mon, 7 Dec 2026 17:02:30 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	jgg@ziepe.ca, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, zohar@linux.ibm.com, yeoreum.yun@arm.com, 
	aneesh.kumar@kernel.org, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 0/9] attestation: Add a common subsystem and TDX
 support
Message-ID: <axbYYhbOjmKKK_Ey@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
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
In-Reply-To: <axXPfQwlEwKsXy0-@kernel.org>

Sun, Dec 06, 2026 at 10:11:25PM +0100, jarkko@kernel.org wrote:
>On Fri, Nov 13, 2026 at 05:08:29PM +0100, Jiri Pirko wrote:
>> From: Jiri Pirko <jiri@nvidia.com>

[..]

>- event-log: firmware TCG2 log (base spec should use a generic TCG2
>  name rather than 'ccel').

I renamed "ccel" format to "tcg-event-log"

[..]

