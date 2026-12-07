Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659798;
	b=zIsljf3XZWe0uq10xm+7kbB40PyYEH6SJhXXYmBTzef6LhP+pBUFOOW76NUn6P5MezcS
	 Jz6yOEGCUhxpsjwHV9D3HkHs/T8oMneDyICVSmb1FnhlSI4u4uMBiho62Up9Pmvysm3jZ
	 UqJykgVdl9iSR6Ml5Vv0wvshtB7FFN8CyHSIMUZUo2P4um+4mBF0jo106T9y/hP3F+OQ6
	 jVctm9Aj4fKWvbqzkuYDtp90DTUrnhYdI5cx0E+yGSbo/02D8SmcNaTVa9KbZbMMu32/3
	 YGvea1Ufgbhqu1gEwfnA6e81cqMQiBPaX6OWt9Mqs1THww7+QrBIoQeD+Eorm8pk+Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9seOgLuCopEYFscLfu95tTWoCPXFsIgY9JEwfW7tPjQ=;
	b=ERPn4agLJUbTs9bO1v0CweZdmEEdA8oElWAfnqTIF8id/Jj2KF8fyo68KFNlCp/Kn0Bw
	 CQSK3NUJGHW/AKIskARQSEiXDod6e82tKHhZt6YTD3vqe/7BirG9uESHtqihNG11Tna11
	 i6sRPk0E3+NBpjfzEtFnxrn/XRewoGylNfjG5mFOfwbhu7I5FNjVoU24PIehJsGiw5MAZ
	 J2nhgCzEyf05+OtIteByvK5SCbadDobOC/4ML2tK74AkiupkWJMlxebSOhsIXOBT3eq1W
	 4+lYW/IRDKE/NetS/PmUwlHRNDhkm8XRXMgi/3vpu5V2tfdAj9paBQ/LYTifrYTv6jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=ZsBbUWLM;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E1E606A330
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 16:09:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71E1E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=ZsBbUWLM
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so32931625e9.1
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 08:09:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796659796; x=1797264596; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9seOgLuCopEYFscLfu95tTWoCPXFsIgY9JEwfW7tPjQ=;
        b=ZsBbUWLMMb0STJrq9J5NAPFaZr8482r26M+xhlJEV3StbRDpuPGCdRKVLyKRNVGAdN
         jJGStpO+hr904FPFMHgKf04NsETS9raCx3alZZ6WaJCCxQGUDe5/WIpQ3HoAgqKk8EJL
         7YHtxQRjf7CBpAM2CoFiVG8R1X6y04IOb8MyN8fWzPkAn1l0xXUzfd3CY4EcLBMc7Fyz
         J6VkHHisCNI7CijZ+cRda2+qtRzoMeVmy0rjODzzBmuBFhLWz0SVHerkl5NclGo3ith7
         R8Sj7vLKj3kUU8ujOzX9bP1SX45j2Sl3R5GlfVO+PRUqy9P0KlEDDD4QE/0ltD7u7CUY
         aQSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659796; x=1797264596;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9seOgLuCopEYFscLfu95tTWoCPXFsIgY9JEwfW7tPjQ=;
        b=mG5MEZLvnPaC66WAQ+ohoI8qoivepDLp8cW5TkIcUL3DgPNSJsJeM7kqFsamW1vgFD
         L35JVTzRAUKKvDW7fM/g98TEfuU/cDxY3olLm7lirmlqshIGFhi+svVRpFJsyV3G5U49
         AA7fBhLJ11XbK0iymj+zlvnX078yu9QrxghRUfXe8/h1M7jF33v+SWhuBzpZ5/LpwNXR
         04bIRb9z3cWTDr/261IGFKPxY35/A7SawapEErFHLVYAQiUcTCm178we0fO1AhD4rWf3
         Wc68G26k7KVk18dkoBOadR2YmcekwzBjtFBaP9eIES0LDyVNR26s9xRFC83jfhRx8kQD
         oWOA==
X-Forwarded-Encrypted: i=1; AL+hErHAOu27zMLDqhi4jK3VLx8XGNEPbwfjJVjC/gjJm/PcpwwF1H3xPRrQJSZhd/GkWiW8A9c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vi5REFsRvVC+1Ofm9j0y8HErQxBBhuEOwN9r70bDBIv9ZgrCr
	zZc/hRh4yY9aj7wSEVbRbFaBgodD9vI9V1oX7AjnDlflYOCr5KBS24KsJuNVApD1adc=
X-Gm-Gg: AZFdTZdpRE6zp+gFDzj2wBN9/uWmID4JDot7x/XTMeDYbULJQkLHuWUzWZl8ge30oGY
	sX+QxjttY/Y7cvx0HJpIComsCEmgVkRcHo/E5gblVZOSqwLc4scsYt1kX2xEAaw5ARmRgbaUjmY
	GpSfgZsbwWvhibBoXPHPbUMQ2Cr8zV8mDaN669oO3QPwIkk27v1RaOU8p0CR4wA95dFkGPku/fD
	JYkUYHjXx4p/eM+HszpDz+8b7nLVZQuSeOFZ6h0vM3NnTF9BMGProP51decqPLp69TPjP+HzON1
	4W9NzrwqzzvdwuDQqdkHNzhIZSTekAaH7qMBeRvjIr4mNnCUiGSME5+QeQpvRO+k72kFhuzDgBF
	HGB5xixD36HVe7zl+hbv3dP1ilXiJPO4T/1H6FKqcLnzNrRgw9EStxlJveXXc1xXL1UChVXLg1z
	ZqjY4Tn+IvgCoLi0AJseERrSx0siiKXLgKijAxY0cpgPh2o3zc5JJ7NBpCmcZluI+OK/CtKTfQU
	GDo8X9z1IILgNyy4DnlhV47FzdsgI4ohZrDw9PeKBlgy0XRoPpMA+fWMDNx3QwjhO0voMeAQyNw
	ePpSKtZubP2jN2NJD7LLOLao+brfisF8qAtV
X-Received: by 2002:a05:600c:4e52:b0:4b4:a551:681a with SMTP id 5b1f17b1804b1-4bbeb8512bemr235518905e9.3.1796659796460;
        Mon, 07 Dec 2026 08:09:56 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm24099179f8f.55.2026.12.07.08.09.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:09:56 -0800 (PST)
Date: Mon, 7 Dec 2026 17:09:51 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, rodrigo.vivi@intel.com, 
	cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, jarkko@kernel.org, zohar@linux.ibm.com, 
	yeoreum.yun@arm.com, aneesh.kumar@kernel.org, dave.jiang@intel.com, 
	nik.borisov@suse.com, sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 8/9] attestation: Add the TDX family specification
 and generated files
Message-ID: <axbZjG5SxkydgL97@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-9-jiri@resnulli.us>
 <20261202201130.GA1083313@nvidia.com>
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
In-Reply-To: <20261202201130.GA1083313@nvidia.com>

Wed, Dec 02, 2026 at 09:11:30PM +0100, jgg@nvidia.com wrote:
>On Fri, Nov 13, 2026 at 05:08:37PM +0100, Jiri Pirko wrote:
>
>> +records:
>> +  # Fills ctlv-attestation's device-info.
>> +  device-info:
>
>I feel like this should have some more syntax around it, this is not
>introducing a new record, but it is hooking an extension point set
>somewhere else. Without knowing about that there is no way to
>understand what is happening just from this text.
>
>Maybe it should be in an 'extensions' section for more clarity?

I did this for v3. A family now fills what its ancestors left open in
sections of their own, one per kind, as a record and an enum are
filled differently:

  family: ctlv-attestation-tdx
  inherits: ctlv-attestation

  enum-extensions:
    evidence-vendor-format:
      - quote
      - quote-dice

  record-extensions:
    device-info:
      mrconfigid: binary(48)
      mrowner: binary(48)
      mrownerconfig: binary(48)

The name of an inherited extension point anywhere else is refused, so
whatever is in enums: and records: is new. A name in the two sections
that is not an extension point of an ancestor is refused as well, so a
typo no longer silently declares a new record.


>
>I'm also wondering about the symbol namespaces, how does that work?
>
>Like this is in the tdx yaml, so how does it know to look in the
>attestation yaml for this? Are the names system wide global or just
>global to all inheriting yamls?

Global to the chain. A family has exactly one parent, named by
"inherits", and a name is looked up in the families up that chain and
nowhere else. Within the chain a family cannot declare a name an
ancestor has, the generator refuses that.


>
>It seems like this could be regreful down the road, maybe names should
>be fully qualified for extensions:
>
>extensions:
>   attestation.device-info:
>        mrconfigid: binary(48)
>
>?

I left the family out of the key. With one parent and names unique
along the chain, the name alone says which extension point it is, so
the prefix would only repeat what "inherits" already says a few lines
above.
