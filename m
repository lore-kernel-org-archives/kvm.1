Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998697;
	b=Xq+XXO6zDtk1JQapy76RmjhU9NsXU5rH94xW+OrGs21tBaJn++wrYhbcER8Ltm8R9Czu
	 r4c1FnQ0Ttjj1YLhZOzfg6nuvrvxoL0DffDkBHpBTEVL/g8YDbZUHBeEmKH5w9L/ZU7ek
	 uJsKO8Xrm4yFaRSq+wDDF0lguIgN2FEQxQSx8diFHWZXgqC+LdHHCFY1Pou60Kj6aFnqR
	 37E+OmJ+ohrTeQRnsZJQj4kV2DXbxtal9ZtA9ITZ/5Rk///QwpyLKgx4lvgZwlUNm1sYo
	 pO3CQ6qLiWFc4gOdrF5FQY51ms6RmLGDnKkTKswUTw3R3gCk8v0phLdFfOphyRZWDwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jCihCRAZx8OVtxXlmHcJp9rhcVcvi+fNAaDi0dXCfW0=;
	b=Y+irvb0TFWJcvMfWbS4nZK+Ut1m5LGod5XDweiPNCuVawA/uVX309cH2+gfnCAEZ28ag
	 Q2P7uDdPlYvA4LzJrhE7CG9JDm6jgzVLyxwczKxVzWf2w53iyBeeR2zCo5FjNUxJN5LgH
	 h+Yvgx1TjAz4Z5QMLEx9mZYKBik/+NWlYnP6qT40SF4kHZxt4hf5rKZCvBZgHSffGSfQT
	 XZG/SXMaCGbFxqtmHr7Z4Iq1YI46HjcNoKeJ1msdOFytBNqRUOCP9dbY8Lyvh5a1YXmNb
	 Ga5OXrxd25ZLs/mNC1HEeg4owOzEtp9hWcN8jjT8dIb9fT2ALHfArjtHMrYgQrjhOFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=ZMterSZz;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19603606A330
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 14:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19603606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=ZMterSZz
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94a08e4f95eso84222785a.1
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 06:18:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796998696; x=1797603496; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jCihCRAZx8OVtxXlmHcJp9rhcVcvi+fNAaDi0dXCfW0=;
        b=ZMterSZz5IfYnUy/b5QlPNUYuIGffxfTBwMzsgLtV0RvRCrH+6rn+7vS4l4/SwHIag
         9pvBfVUbh0LsFMU9nJhhbHzKvFnOLKO/1Ft7oxRq0nUWXqOc+ZyD3r9GvIiT/wVIN2A2
         KxnGWvkWa+mofpNvQRkut6/s+R5DBimuoP+xojU5Z41BDGiz6x/kQ+pQuoKpaPkVVxMi
         itBYQF5qegq6OGbn9hkv/mdcWzW0ZHFmneBujZH8QvAiqhUY9bfaOYMhvMpZbUBrU8Yt
         tfMN3HvryAu0EeC85CqQF9ofX9Zj83t45SOGoQYWV3zX62s4Y1qDkipu8Omi1sHBKu4g
         wO5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998696; x=1797603496;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jCihCRAZx8OVtxXlmHcJp9rhcVcvi+fNAaDi0dXCfW0=;
        b=skWQBWL9lv5Wo95YY6SzcOkDxY69tEYF/8LVPmKlKloUv9TdZ/vBejzoYsBBkmJkeQ
         d/+mn2TQLFCKJItCtw2qYnWraBjGKHUj5/j7bPaYusP/ATvZGOzm7xJgWpml7EfXi/Fw
         vvY8WyB5dy6fAaaDmLRGkWVz+y1guqtX0nxjaFi/seJUiEqiaz//JuqRsRfs1iVj3Pr/
         8lzOuzunT3mwo6J0jM7/2Fj7rmvSf6p0I1sbW2AB8uisl3ybDJCWi51c2kVzVFagtqLZ
         rBq9KQmxqSSLg7k3zTrq9GwV+JK7hWbka4J/VMkQXPa2z5LGeA/MrOwGQGBEEmuhwayt
         5eLQ==
X-Forwarded-Encrypted: i=1; AL+hErFZ5meoWIWV51ArWQXerfcFlbOxSosPEzTwpwZF/+d4XrFXRCZvoaevArtjdzAC4yVfzlc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xQ3amk50vPqNVn52DqTp6P8t0K81zMc+3h/uHKT/c1pZ1Rnqd
	JoL+jvj29oaRQnlbh+Z2Kh5gIs5T++98eE09Q6nQ3IX/rPvQn7Plt7ATbc3REzyHqbM=
X-Gm-Gg: AZFdTZd/LA+U6Gyee5N3bb1NAQ27WKZGx3ACFbH5zrrxoq7nXg0zX0VwnASthDlKwJS
	r2yCdVyVrr+7OpfvizQHrwoxVhVAHy10Bep7u3x42jztRxhSoQyUxeUFtcDNfGrJlXZGOVzT3dO
	y64nRXFFB/n/fTyn4/SadycTfAaRp540k9G6cXAmS1uDCj3rdOM1N9ogPeWWANhHjuNWASWjGbG
	xz3q/QgSfQSse4nSJSH93jOd8d2BGxRoqGzlfTJgBcAbJQo/7SNr0bNGq3/jxdURJIXE+Tah5C+
	QzdC0k8ytG0bS9E5L1z/vrgj3JeZ5Ftin9M7ok3pnR4R3WHaHobB5jjwv5ODIXLDvWkGL85zDhP
	2hfOCyRw+cyAjSmMTngBS6RFkn/HeH7ayLhib4PLi7Jq4a2D/Zrx5TPxZS7vgaXWwzlVZT2mGAZ
	+8THk9BAd+3L3zvQwHw0WIMKvPMU0Cg6nrTReZFQumTJDJPMdoKi4AYTuGZbXaon8Fp7H6tEiIl
	UP/mxA7ET1b8k9ZTV2j1G34MiO9k6Y5hgG1XLKFc8B1mxNnSloRcXbp3k41WyjbKr2hyGAU2pL1
	+CXDQw1nhCpJ20KWPH9iKzSVu5yBcdwdqnrNaKN8xRmaZg1YGIkDuP5EdHBGkuR8YBnLE8tv2V7
	vNiIK2MSC9u7p/ujXd4C/BZgCJuzAVSs=
X-Received: by 2002:a05:620a:29c2:b0:949:8d02:38aa with SMTP id af79cd13be357-94ae6dd86b4mr387265985a.51.1796998695960;
        Fri, 11 Dec 2026 06:18:15 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4be12besm240284685a.8.2026.12.11.06.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:18:14 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc1Rt-0000000CqfH-2t2s;
	Fri, 11 Dec 2026 10:18:13 -0400
Date: Fri, 11 Dec 2026 10:18:13 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Reshetova, Elena" <elena.reshetova@intel.com>
Cc: Alexey Kardashevskiy <aik@amd.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Dan Williams <djbw@kernel.org>, Leon Romanovsky <leon@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Steven Price <steven.price@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Lukas Wunner <lukas@wunner.de>, Ashish Kalra <ashish.kalra@amd.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"driver-core@lists.linux.dev" <driver-core@lists.linux.dev>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"patches@lists.linux.dev" <patches@lists.linux.dev>
Subject: Re: [PATCH v1 08/10] PCI/TSM: Add sysfs lock and unlock for
 guest-assigned devices
Message-ID: <20261211141813.GD2497031@ziepe.ca>
References: <20261208134037.GW1074888@ziepe.ca>
 <IA0PR11MB8302692E1DBE7F9A92462622E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208141330.GX1074888@ziepe.ca>
 <IA0PR11MB83027C97E2AC18BCE0201BD1E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208154010.GY1074888@ziepe.ca>
 <IA0PR11MB83029DC1FE5F3035779FFB83E7552@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261209131840.GC1074888@ziepe.ca>
 <IA0PR11MB8302B25FD73F82E74E7971C4E7542@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261210132108.GB1855835@ziepe.ca>
 <IA0PR11MB83028A44F209594563F49BA0E7532@IA0PR11MB8302.namprd11.prod.outlook.com>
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
In-Reply-To: <IA0PR11MB83028A44F209594563F49BA0E7532@IA0PR11MB8302.namprd11.prod.outlook.com>

On Fri, Dec 11, 2026 at 09:08:45AM +0000, Reshetova, Elena wrote:
> > On Thu, Dec 10, 2026 at 12:49:26PM +0000, Reshetova, Elena wrote:
> > > Next, when host invokes TDX module to do measurement fetch
> > > on behalf of guest (and passes the guest nonce also), TDX Module
> > > based on earlier recorded information can determine who asked
> > > for this measurement request (given that nonce should be random
> > > and bit enough collisions are improbable) and would know that
> > > this this guest above and update digest respectively
> > > once it gets measurements.  Having host indicating his own measurement
> > > with some input bit helps here also just to save time for TDX
> > > module search, but it is no longer required.
> > 
> > Please don't rely on comparing nonces, nothing should rely on matching
> > random numbers when we have definitive knowledge available. Just use a
> > bit.
> 
> But where is the definite knowledge?

The host knows definitively if it is collecting for itself or for a
specific vdevice. The host can always tell TDX module.

There is no integrity or confidentiality issue here, a hostile host
can only cause DOS by causing guest evidence collection to fail.

> Host bit will only indicate whenever
> this collection is for the host itself or for one of the guests. 
> Or are you saying that *in addition* to this bit, the host request for
> measurement collection should contain TDI identifier?

Yes, that's what ARM is doing. Host knows exactly what it is
collecting for.

> (you dont need the bit in this case actually, you can just provide
> NULL TDI identifier when host collects for itself which is always
> from host pov scoped to device SPDM session).

Yep
 
> I know ARM's RMI host measurement request is VDEV scoped, but

Yep

> for us this request from the host side is scoped to the device spdm
> connection (and since only one SPDM session is done per device,
> this equals to be device scope). 

This is wrong design for all the reasons we have recently discussed..

I'm not sure it can even work for all the SRIOV cases?? You can't have
one digest per PF shared between VF guests. That is completely broken.

> If I understand AMD spec correctly (Alexey please correct me), AMD
> is the same as Intel with regards to the host facing interface,
> i.e. device/connection scoped.

It sounded like it, and has the same problems.

> > With TSM provided nonce, I think the idea is the host triggers a
> > collection, the TSM stores the digests, a vdevice is created, VM
> > started, guest observes the digests from the original host collection.
> 
> Yes, in this case there is an additional requirement for the guest to
> securely access the digests from the host initial collections.

Yes, I think/suspect so.

I think probably end up storing a 'VM current' and 'freshest' digest,
and you need a specific operation to make 'VM current' match
'freshest'.

When the VM requests collection it will trigger the above
operation. This ensures the VM visible digests change in sync with the
VM's expectations and don't just randomly change while it is running.

The host decides when it issues a new physical collection request to
update 'freshest'

'freshest' would be stored on the physical device and 'vm current'
would be stored on the vdevice

> Btw, is this model smth Linux ready to support in foreseeable future?
> i.e. do we want to design the flows now with this usecase in mind in the
> way that even if we dont enable it now, the overall flows/structs/etc
> are ready for plugging it in later?

Everyone seems to be reacting to the one customer that is asking for
this weird flow, so I'd like to have some notion about how it should
work, especially on the guest if running on a hypervisor using it.

And from a guest perspecitve we can't have the digests changing
unpredictably out of sync with the host provided evidence.

Jason
