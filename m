Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738164;
	b=QP/3Ac6AN8Ddm1weaib+ykDmtKqtTk5JRY74QYxGLSarRJehJyp5fLhvQHQAAB0RfjD1
	 Wtn8xvOUuUHq9857H2Jb7s6s7fR/ftn4rw6Zo4lSgh/qnHEgCcrX5ItQ6qmP7Lr9tJAbS
	 inC0Cz+zaXRwCVHzm+6dNUiS86L6fN6F6ytKSlNsy2/WaBQ/Bh/tp1P3voy+1f1OxDexO
	 jkPmi88cNp9vfQlPaYCTIH9FKJebhJsT41PO85ORoOjGf49lHj22bXjDD69ABG7Nd5fU3
	 vIVY82G6t0ivIyySlE4JgID4XHst3p41XeH4km+EqvqFr/hVhQwONtxTrk+xQf2xJBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=XPW6ia6FmAUuVIFpV/59woldxz0OnU7p243HGm/ro+4=;
	b=atwOLD5wWEEiz8V/wSC3tc2lkcbRBy/uDpbSKmQA4McgiO2ndIqTRIhJlz6A3x4i+s9X
	 pDw9r8E3jNJXDj8Z8EzhJdhvTsmzsVM9H/L88+9Q5W++4gbFQp/79i85JrdKXRARQl/RB
	 vk1S5wVCoeoS45uHTIF+uTPhTjeKm23wxgyBK6hJ1rK83eN3nQ4bifG8A36D9+eyXQBBj
	 5Mwdz9NpS9YCt0vdDHgNx6YQyFVk0nK6VmwA4NgjRm2f0baL32iraoEfnFcVPglNG16M4
	 ZZRn1OBgyBUrvhyNOvhpdu1+NiKb6ZpGbccmtoPM/722+9/qa+htB87s5qPBHLZfKRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b="Vjq7B/Nc";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A376606A330
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 13:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A376606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=Vjq7B/Nc
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc0b0c5eefso4123785e9.1
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 05:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796738161; x=1797342961; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XPW6ia6FmAUuVIFpV/59woldxz0OnU7p243HGm/ro+4=;
        b=Vjq7B/NceijlYRHzodXk3iiwhraBa4IVweWu8G94PcsB477FlfL6vTUihorxVycQah
         syVXsfC5O18ZwHOqIN3I9LWTKBypF9KiBuSVZJAsOOKdFyLOJBERpqwSAvuboDwXjxRc
         etGTMGvWbEmHm7vhWhfFKbiHZ9qM/MzAnQAdkvw04hh9/tRugA+4R2veRYxtWDGXvSKv
         0zwTxFrDj2FeOMH5tDQGHIDp4uAtIQMnqvn7NeNUr6v/8QHyuZT3uqMpJUNlctOgPAZM
         Pvdv+nMy9B1Bt3SMZDfo83xf4RB82NcVZ4ey5OHjA/V4JLN2yKeXk6AYZTNkg00vOmBC
         ZSRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738161; x=1797342961;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XPW6ia6FmAUuVIFpV/59woldxz0OnU7p243HGm/ro+4=;
        b=wKU86mzh+3vlftLU3dIGdUWkWyORM6Q6CEVGa8mS1GUedeLxHcGrgoqmYjIuV1kh7l
         F012zjk/ECHOzpbSr1T0CrIju+Z3WbnXe1B8NWajDPuELxLo8+G6XlU4iMN4oAPVHwfk
         K6NocjpDeyKPXPcbtX0hIA10mMD9sWe0OaR0YkkgeFV4OcS8K/h2aQ7IAqAbu44YrYDk
         P0ZO8ZV6YvPkqrik1h3BFsWcxR/Bb+QLD0x00AGlpZ/foauz5IczyxShCYqXrAfcOXqk
         YDF2jlGw3oPx3gVPlhgjU4bKaAltt7jlKPa4zGuGp5rCGCM6QHyHwVIwz5I7zoDN6pos
         2yDQ==
X-Forwarded-Encrypted: i=1; AL+hErHq+Gr8NgaSZGHsHtxVeJ+uaV5QfXeDiXZWR5382TkHOzr4t0UtJIeIF2RuICsGYsLWYfg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HPBfCrUkZU6rNktbiOMykAo4tbVUJjRWXULbvQVS8u37Vq4d+
	S0adwPuAv9MKRm7nH0HGs3bAy4Axqzb8nfe5P8GBI03itTbeZ3LeVvIK35eBbx8IV1k=
X-Gm-Gg: AZFdTZenMXP3NJHFRBsnaquusO+KCwGWyK96CNoZErD8byphcItjpVqrcR4uDOHw9bp
	N4T1B597gw3v8hSAVt0ZhD/TmTHYH0Z3oVo5CqWQ1XBNhU2nFqq0RFToBV8n5uFIWhfRTp/BZWb
	aKH4FnWJMskhGOJu2lnKrOStOHzmKfLwy1EX7TYjYArl5yxOA2jYixvb4ouijfsmMMSmyHd+NFl
	8KMSfwZGxhDGH4Tekjj49QRDWG5WPXarFLl733yAmLic6IxnWzc2asy4ZRsCYfbdt0R9DckZ8AV
	5c6cFW0eBKnFnW00KOA0+pVEU3Sjih8SfvaW9bV+VYc18k1XjUOoTKGumZf45ayYy6xFpO7hSGp
	OBNLWqUX/s0mAXsp6HJatnFhifHEXNhAIcb6cYLPfKPyN97Cgp9ufZmualbbq8UVF29g4vw9bFE
	LiGgJSYQJLpont/kSWF7B5Zc+CrpPHHOLmNc5ONjSvoAmQFeK2pGUI/cBH4EYGjo8k+WsEhoJtT
	TOqtb7jB/xM6DzYidJdcU0X6pgOR0+aCw5n/8JMuWnO+PFnUOFJ8uY2saETkkW9budKvZyvf2TI
	+XmglofmAVFS9r24zQnegtQyGmPP/cfeHOZewL8=
X-Received: by 2002:a05:600c:3acd:b0:4b2:61e5:b2f4 with SMTP id 5b1f17b1804b1-4bbeb8be3e7mr281764185e9.11.1796738161050;
        Tue, 08 Dec 2026 05:56:01 -0800 (PST)
Received: from localhost ([140.209.217.211])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a2796sm30517325e9.0.2026.12.08.05.55.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:56:00 -0800 (PST)
Date: Tue, 8 Dec 2026 14:55:55 +0100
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
Subject: Re: [PATCH RFC v2 3/9] attestation: Prepare provider and instance
 core
Message-ID: <axgK--TrFI3uaL-w@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-4-jiri@resnulli.us>
 <yq5awlpp1nre.fsf@kernel.org>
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
In-Reply-To: <yq5awlpp1nre.fsf@kernel.org>

Fri, Dec 04, 2026 at 08:57:41AM +0100, aneesh.kumar@kernel.org wrote:
>Jiri Pirko <jiri@resnulli.us> writes:
>
>> From: Jiri Pirko <jiri@nvidia.com>
>>
>> Add provider validation, instance registration and lifecycle management
>> for the attestation family. Each instance is a device of the attestation
>> class, with a node under /dev/attestation/, and embeds its CTLV
>> instance and node.
>>
>> The provider descriptor is one immutable evidence and MR contract; MR
>> state follows in the next patch. The core object can be compile-checked
>> here. CONFIG_ATTESTATION remains unwired until the CTLV handlers land.
>>
>
> [ ... 444 lines skipped ... ] 
>
>> +/**
>> + * attestation_register - Make an allocated device reachable.
>> + * @att: device from attestation_alloc()
>> + *
>> + * Return: 0, or a negative errno with @att still to be put.
>> + */
>> +int attestation_register(struct attestation_dev *att)
>> +{
>> +	int ret;
>> +
>> +	ret = attestation_registry_insert(att);
>> +	if (ret)
>> +		return ret;
>> +	ctlv_publish(&att->ctlv);
>> +	xa_lock(&attestation_instances);
>> +	__xa_set_mark(&attestation_instances, att->index, ATTESTATION_REGISTERED);
>> +	xa_unlock(&attestation_instances);
>> +
>> +	ret = ctlv_device_add(&att->node);
>> +	if (ret)
>> +		goto err_withdraw;
>> +	return 0;
>> +
>> +err_withdraw:
>> +	attestation_withdraw(att);
>> +	ctlv_unpublish(&att->ctlv);
>> +	attestation_registry_remove(att);
>> +	return ret;
>> +}
>> +EXPORT_SYMBOL_NS_GPL(attestation_register, "ATTESTATION");
>>
>
>I ran into this while implementing SPDM attestation. We should keep
>ctlv->registered false until all registration steps, including
>ctlv_device_add(), have succeeded. Enabling callbacks should be the
>final step in attestation_register().

It is the final step already, only not by that flag. A callback runs
for an ioctl, an ioctl needs an open file and a file needs the node.
The node is added by ctlv_device_add(), which is the last thing
attestation_register() does, so no provider callback can run before
everything else succeeded.

The instance is published before the node is added on purpose. The
node can be opened the moment cdev_device_add() returns, and it sends
the uevent, so udev or a tool waiting for the device may open it right
away. An open of an instance that is not published fails with -ENODEV.
With the order swapped, there would be a window where the device is
announced and every open of it fails.

The order also keeps the error path simple. If ctlv_device_add()
fails, what is unpublished is an instance nobody could reach. The
other way around, a failure after the node was added would have to
take back a node userspace may have opened already.

What did you see running too early? If it is a callback that runs
before attestation_register() returned to your driver, that can happen
with either order, as callbacks become possible at the last step
inside it. The driver has to be ready for its callbacks before it
calls attestation_register().

The naming does not help here, I admit: ctlv_publish() sets a flag
called "registered". I'm renaming that for RFCv3.

[..]
