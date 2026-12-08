Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744413;
	b=KfgfesWGXp7s5cwd9cPtHEMCL02naQLIRIg4S9Qw19nSu1l/gKuesZpu2SvA+dx6/hHp
	 WMQOQ+UyNwIDGDHhlKik6wkQ4t10RoG/Ee1AGWfHkd+hqGYjfT60V4zQbupDEIyyhCipQ
	 NsDuQ6yeozWc9ROR8u38rwy3X5b+Mog22krnMmfKcfOowtJDJda6mvCXzL327kHejiShg
	 DFmK5FU5VA1JiKJBrmu4XlTWXJc7IzOx+edSVBZErXDQ1NKbkFuKBdBpB2V5zkLD0fM1t
	 Cj0slNAKkuoRQHgoGgSH+clPyZM2K496v/CPIjgcaPCrNHm8sAV5gMN9N1D5ParDQ/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=1Ar2hAYt+foQdNqwQpQhmnB1N6uAN+3ykRnRI0qLoDk=;
	b=DUEkTWtl85dNyfnz8nxnhV+fWTQGEIa8c/ZQ0d6XzATdc6A6HHzu6ECkVaO5WNWGeFWv
	 QRnrlJgMrMCbMrabzJ2lDhLZFUBPu38okjgYW4WHDk0U2i0RAHLGaBDYBJ+aM8D4TkdLE
	 E9VoVlJs5Gdiz/KYVHoko2v+D+9JvLf18ESw5vZasEpeyAjrkfoC/XKS+igV9JGXEVIw9
	 XBCxX5xJVrNm8l2yb1N6WxBHWB/HDIC7Wjmow6lP8fsr9eSrU4E0EenKXNRbB3JAhvWWm
	 X+QaF9gDeJMDVjcrctsgx6q6tqvIf+060YFhcKGsKPW1umscEqpMWrLEl/fXSW1nrvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=f2JSaT1i;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BBBA606A31D
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 15:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BBBA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=f2JSaT1i
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55c48582654so43982701cf.0
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 07:40:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796744412; x=1797349212; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Ar2hAYt+foQdNqwQpQhmnB1N6uAN+3ykRnRI0qLoDk=;
        b=f2JSaT1iK44/OQmYENnUPRIvXCcYkgdmxXXvxLAmocqkcMGFDXRFL0dDf+BVFfeB8u
         as9XkhGVhPOtRLOqbF+Rqvv0urAhJCHz5qoBWWV4VyrDurky73nXHJx1TNA9hceGM7Io
         /+ge0tq7U/ym+rqwAMFPSadFpotdzrLb4vcTS5TDXwWtwUfRWxF/5u1B3jZvj0Xdg1Yo
         ZefjYNtdOuOVD/fWSviKLvZVCo8SHR0CVVAZrANgNWsHJoROcIJ0ea0MLEp9Bvgmw/JD
         wAs622wzvLZRbeyk14Q6Pt9fA+h9tdAecCvlrITmIVJIkJrGZo/BWkyier4xXy0+8HS6
         AnzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744412; x=1797349212;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Ar2hAYt+foQdNqwQpQhmnB1N6uAN+3ykRnRI0qLoDk=;
        b=J/tic0SUbsdOs7dGwgXxDsIOBXTRGkm8yGvSLRl9qHu10qPDxSfz9Qe2xKDYtrwBpU
         7xZ3pE1X0oxoEJHmtiCFqc1WBR0kjHD5BDT0EZXxcY6R5q+HVC6l9eXbL8GTlD+Gevg8
         23bxjufByaWgVYkXZ/YW1gbcqWNcbV++4++J2WA4fWq2CWaK5zSIeB3Fn9OC4JtW7lTE
         2AbPxo/Dq+qPN3BBodSU4G2N+yPLiIgty2ukAKmlsPDFXNUguu+VxthjqT99wlTL02yw
         Ar9Y0JMgFp9nGCzDZG+5MkWFhfSUQ4uqDYsw8pbwZSeZ1BdjNOGiPQQkXma0sxPyYI+H
         xSzg==
X-Forwarded-Encrypted: i=1; AL+hErEmyzUDGNoLNHKIMJX2slnqS2yQA0FIYUoNsXsAScJbfSbuBFRdra2s3yBNQaWkyz6s/0A=@vger.kernel.org
X-Gm-Message-State: APuU4Z+V/M7JS5Lri/+MOSkBURPSZJNPJFvDeEl1KgnPf1qz4khgFHNn
	4XTAuyb7yMv1VfNYKdrl9Vu+1LX7DeFaOijekEy6YDKRDO5D1RxYOdFkNyJKu3H4naU=
X-Gm-Gg: AZFdTZdFw97fv1X5AVLly0qjbaVTLGFCcDRZ3PXLFRuH6DbojHL2275SdcTqRywARks
	uY+oCzq7ns+kw1IInXK2mLTsmSbtYTOM8rSsZSQ0ueBWSUUvzPDM6r9sH8He6hD69s9Mb2w2bfO
	lMtrSaalKYTBqqSDz9G7ekbE4rLFrLuBaCIvEt64ujotRmfHTFGWk33zqvIwjgUFx9pOX2iCnWg
	5581lwXMAFEbWJKf8kIFZOb3bfkDITZaTUW1IChUJ11V6iZwUcVYdtikTfYgKOF+EnRsvFucwfW
	rcVjhFSeAc445tJ2Tq803/Pxqybni2rxWHFPtxYGTHckRCD1kIK/Wz6Xf51T4Hyqq154aoQZjvv
	pUmoayRWndyTyjrFXi1pI0sVkOim6OxgwH795uL753oFgfQUhGiuPyRyD4F4DnqWSqL436Kttoy
	jipomQRg/IlByujLlcSvsJBIgyCzOuuKVEk0zVXUX2bye89F1BuiPvm0YLJYZLxKzAuZZ/2WuBg
	EeU4417wiAXCZE03iBbaCglAgx16MjHIak76WGAdYhBYrFmPetZFem0LdLWbup8k9nGCfBRdEua
	NP4csvOpf1afKg4O16yT0JrxROvUYWZkUbFcDUnMZ0r9R5slyHQQAipkEiBAYHzFiRDqCyIo2XD
	XRr648yey
X-Received: by 2002:a05:622a:2506:b0:536:65fb:fff5 with SMTP id d75a77b69052e-55e38da0144mr191589291cf.60.1796744412284;
        Tue, 08 Dec 2026 07:40:12 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e36649c3csm117285241cf.14.2026.12.08.07.40.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:40:11 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xaxIY-00000003wrN-2PzF;
	Tue, 08 Dec 2026 11:40:10 -0400
Date: Tue, 8 Dec 2026 11:40:10 -0400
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
Message-ID: <20261208154010.GY1074888@ziepe.ca>
References: <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <IA0PR11MB8302F3D11CD443B517AD8A4EE7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208134037.GW1074888@ziepe.ca>
 <IA0PR11MB8302692E1DBE7F9A92462622E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208141330.GX1074888@ziepe.ca>
 <IA0PR11MB83027C97E2AC18BCE0201BD1E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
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
In-Reply-To: <IA0PR11MB83027C97E2AC18BCE0201BD1E7562@IA0PR11MB8302.namprd11.prod.outlook.com>

On Tue, Dec 08, 2026 at 03:14:43PM +0000, Reshetova, Elena wrote:

> Guest can indicate to TSM directly when it requests a measurement
> collection, i.e. for example by inputting a nonce per TDI, aka
> TDG.TDI.WR.
> 
> Again, I think we are in agreement on what should happen and what
> properties it should have. I just dont want to rely on host/KVM to
> orchestrate this and complicate that part of code.

I'm not really understanding this flow.

At the end of the day the host needs *two* different ways to trigger
collection.

The nonce isn't really the important part, the nonce is fine to flow
through the host.

Jason
