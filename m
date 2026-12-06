Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598496;
	b=3HhEXCPek7aAY79ROwSA++yTa8IFD6TxUWNDGBglWUkdqESC8gQmZwNUJSzLVuXuBBQJ
	 Bb9/4umiJdhARqDsLLfy9UrBl7dtIveFzisW7Br9Kfj/V2CDjCXZkvT5ECETuEw78ROUc
	 iOBGb8B/eSk/e8ahlk3Ql+vjDocyrRK/HxrTZofV81HAxSoF+mrRcPUgrFD++mDQROfDX
	 YE2iGFu/iobEdvg6AX/FKICb3+LuGsG0QB1cXI9ftXBmG82ooftXG+ECGMkvCbI/vR65X
	 jrONJjqzdcJwGmartlp1XOHsuAeUPYeGq5W3AylDMsWewDyKrBzhgR40dGM+detMyEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598496;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1iYn657FNtfScrpsFEFWpSxeC+Dr9YT7Ha8VGLIWKMA=;
	b=IVQeTVuFyPFATDJ1O/55wJMx9gU60T2gGLfocyNkznyW8xusKtdNC2v46+HoTqHuG6V1
	 c7NQewj/q5MpFlDxRR25yYhyE+s8c074NkIcYk/hJIpFAQlOHO8vfng+oHuXd+seYD1Ps
	 NnVJUkhc5nWAcrtqIcM/MqRJ2qYKE16MnkNzy99UD2QBmaghW/slULo8Fun1FBKfnvEDs
	 uvpFXRZAj9rITbgEhRhRF8Lam8SUfrMV8kaSpeDKZU9LqrIcLXeG9PrOu8ulmalXoqHx0
	 g4kBA3YOJpeisBQhD5+ISfW5eM2hnYaWRckRMw1xR9RFQ4EJPc/nfMbW4qU1DG1U40w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=cDKQHKki;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A67FE606A31F;
	Sun,  6 Dec 2026 23:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A67FE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=cDKQHKki
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 37E9E1477;
	Sun,  6 Dec 2026 15:08:12 -0800 (PST)
Received: from [10.57.33.69] (unknown [10.57.33.69])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 041D83F86F;
	Sun,  6 Dec 2026 15:08:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796598495; bh=NAQ6g6ur7DAqs1ZHc/0GwvLtsDtpT1b4rxbftTuXJ3g=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=cDKQHKkiVPPIEumvbnXrNBJeaEy+Gm+bVgpno1is4DCgv517PRzGCZoluYwtfNx9j
	 YegbTbVKxiR+ggEjZjpU+L4Yk+qZIvN3MiVsiwIQ04S2Lipb4PG377m4s9t9+PbFKN
	 8uMBULmsh3KnjYg9kBXFEAVO6QoFFdGBy2Ub69fA=
Message-ID: <c18b8249-0620-4a42-b887-584d68fce8a0@arm.com>
Date: Sun, 6 Dec 2026 23:08:09 +0000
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
Subject: Re: [PATCH v6 09/11] KVM: arm64: Select protected VM behaviour by VM
 flavour
Content-Language: en-GB
To: Steven Price <steven.price@arm.com>, kvm@vger.kernel.org,
 kvmarm@lists.linux.dev
Cc: Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
 Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>,
 Oliver Upton <oliver.upton@linux.dev>, Zenghui Yu <yuzenghui@huawei.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei
 <alexandru.elisei@arm.com>, Christoffer Dall <christoffer.dall@arm.com>,
 Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev,
 Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
 Gavin Shan <gshan@redhat.com>, Shanker Donthineni <sdonthineni@nvidia.com>,
 Alper Gun <alpergun@google.com>, "Aneesh Kumar K . V"
 <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>,
 Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Kohei Enju <enju.kohei@fujitsu.com>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-10-steven.price@arm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261204115725.45272-10-steven.price@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 04/12/2026 11:57, Steven Price wrote:
> Use the VM flavour when choosing the stage-2 fault lock, fault memory
> cache, pre-fault policy and ptdump visibility. This prepares these paths
> for Realm VMs, whose stage-2 tables are managed outside the host.
> 
> Move the VM flavour helper outside the nVHE guard so the shared
> fault-lock helpers can use it.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>
> 

Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>


