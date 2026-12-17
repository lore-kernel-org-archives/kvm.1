Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504621;
	b=SHZWMGj4GIXvW893ew6kx9w6R2GRk8Z3dymW9jdEDfZCLy9qhC1mcOnqinxOZpLvujOX
	 0/q3dQt/bnavar6Bei3Co7j2+or9PuNGAPn0LYpHlnuKkXxZHOUD+Xa5WQDHb+4NtqGFl
	 syTYdj8RxD3Gh2MkJZTB9splwHASN7bQS4O6eF7C8g7dwuAFM4B1icFYvo5tAwbNWfNEy
	 f0TNxVXhfWEfKP+A6ZHvHxj/ict7l0XLPfTYZGzPAq8wUdzfD/1XEOvIPFO0oi7Bkdj0E
	 ywAP2vE+SrfAhwc/ERxVVxw4zlIy6VbvTEaEC9v+5LCd3yb2jYoY7qD1X+bxkes6hwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504621;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=tPgVAVG4tUVOL1R4ihKDDdr4aDvyObTA6Pax0yNc16Y=;
	b=4Si8r6P6RfSWYIsV7N/F2Mlgb34jk/fqXgIrzES/jSd5g0gzrdNYZcKE/bnat1rI9DO5
	 ae+YjfBfHvDeYtcMqgkF+R0ZxPQq9Mx2a90foU70dQ1P5Wz/gH6wYOJJ0W3VHzF2pAt8s
	 4b72DxtlaUCtqGU/6HVDathMbJR5Sb6Cy2qu4uTloZhyKJ+MHQslxc3dZe9+A/C7+y6Ha
	 xpIM5sZ/24bJzdXpsy7vKLWDJZ+IbTdLqm/Q2bvlpL+QbripbS+TfCC6vqhYMQTrKQa5N
	 rXPPO6d9cvMpLe+n3TmDezdjSsPcSA3O6KS+DOkB7QBU0oBO+XYt7DaUFCtqXtX/eug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ZD3cjA+z;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8528606A31D;
	Thu, 17 Dec 2026 10:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8528606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ZD3cjA+z
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 670DE1476;
	Thu, 17 Dec 2026 02:50:17 -0800 (PST)
Received: from [10.0.128.178] (e122027.cambridge.arm.com [10.0.128.178])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8796E3F628;
	Thu, 17 Dec 2026 02:50:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797504620; bh=VmcwisQULRxHj0BEd9eO9EBh9fVfuHTEBAefw5Jf8G4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ZD3cjA+zUU4y54kANldM8AVnnRcVLDsQzny6nL2G7mBM1io1Maoma7Vds41VEPy4v
	 pGcng6Ijqw6frs3pH2SIYFIfP7gsvlYRlMFV3dw0oQETetOoYrZ3RC9/X0mO4HPCmn
	 QLzgSfZoqb4YYv8mYwJn+YpC6YBIPWEAUuisAZdY=
Message-ID: <9d06e764-d0ba-44d6-b6c9-c492dbf2a467@arm.com>
Date: Thu, 17 Dec 2026 10:50:12 +0000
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
Subject: Re: [PATCH v8 00/12] KVM: arm64: CCA: Prepare Realm memory management
To: Kohei Enju <enju.kohei@fujitsu.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
 Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
 Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>,
 Oliver Upton <oliver.upton@linux.dev>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
 <yuzenghui@huawei.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>,
 Alexandru Elisei <alexandru.elisei@arm.com>,
 Christoffer Dall <christoffer.dall@arm.com>, Fuad Tabba <tabba@google.com>,
 linux-coco@lists.linux.dev,
 Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
 Gavin Shan <gshan@redhat.com>, Shanker Donthineni <sdonthineni@nvidia.com>,
 Alper Gun <alpergun@google.com>, "Aneesh Kumar K . V"
 <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>,
 Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
 Lorenzo Pieralisi <lpieralisi@kernel.org>
References: <20261216161749.161009-1-steven.price@arm.com>
 <ayNvXadIuzzLMNSP@FCCLS0092175.localdomain>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <ayNvXadIuzzLMNSP@FCCLS0092175.localdomain>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 17/12/2026 05:17, Kohei Enju wrote:
> On 12/16 16:17, Steven Price wrote:
>> This series adds the memory management plumbing for CCA, building on the
>> basic RMM support [1]. Thanks to everyone who reviewed and tested the
>> earlier versions. Because of the changes to the teardown paths I
>> haven't kept the Tested-by tags and I'd appreciate it if you could double
>> check everything still works.
>>
>> The first patch is new and rejects unexpected stage-2 access-flag faults
>> for both pKVM and CCA Realms. The remaining patches introduce internal
>> Realm VM state, prepare Realm stage-2 setup and teardown, and provide
>> RTT mapping and invalidation helpers.  Realm memslots are restricted to
>> the lower half of the IPA space because the protected and shared halves
>> alias each other. The final patch connects the helpers to KVM's stage-2
>> MMU operations.
>>
>> This is the memory management portion of the larger Realm host series.
>> Realm descriptor creation, REC entry and exit, activation, and the new
>> uAPI follow in the integration stack. This series alone does not enable
>> Realm creation.
>>
>> The integration branch [2] includes Realm creation, REC entry and exit,
>> and the remaining host support on top of this series. The MM branch [3]
>> contains just this series.
> 
> Hi Steve, thanks for updating the series.
> 
> I tested the v8 integration branch, booted Realm VMs, and ran some
> workloads inside them on our real hardware. I haven't encountered any
> issues so far.
> 
> For the series:
> Tested-by: Kohei Enju <enju.kohei@fujitsu.com>

Thanks once again for testing!

Steve

