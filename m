Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272537;
	b=OHbL+nKuj9/0ouAr+RYY5JE4dOWMs7UFtPVGdhJVr49LPMxlAMKJNn+ZTAPoIsicZYf9
	 2wyxd69wLU9J5eXbzcXay48QE4Ki3Q2OCDd9M3stHnLhDrD8oc9QUsRB9gT5NzDOcfwVa
	 bPwiQzNLGhTNmfA23QqeE8tEGBU4BeHUM9DCS16OKB4X9aucmsEadjQ8Ehfw69WOz43eQ
	 +7ChDEp2Rqn4TipCCXj/qlml2lu3XQTlda/tQ/YAq7TsQE0GQrpI9qO+3HkX2t8hyp18h
	 AthoqynKwrn2rJZNd4ThYLwLjWkjO95lcblIktPBMDugYnZHJuJgMrbpkpNNSHyC0nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272537;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=sshwdi0krgxOKCpVsrVznKUhHqZTm5DFA4V4hCQ7Afk=;
	b=xaZYcpMH5fNyd+hTHBcqxvyJ3Vgr2PQmND19+X2AjiwIsceVlh5zHmGPIeb1m0KkXM8N
	 Fh+UjhlBDfN0QKPbXIqueSgo6D/6lshBy6FP6WHvzM6Pwp2gAKkiv506/dWor4U8t1/d9
	 azyNNWZP7bY6Ukljs96Pn+Ay8ya2lsmZ7S7YbfGwS50JKD9jD6KNtyWX9KsZpGfMPjf4V
	 j51868yvlpKMHhEnCZ9BAcoKnMj65qy1qYWEyMW/We4jfknbGrTdYLph7Q5uBcVLBbwGa
	 toZbEC9k7EW9GQ92wQou3FxavrjN7QfXr18l9TpCiDSV6m3AHWUrS2u4VaIoJlzlHcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="D/rABf3e";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 338D8606A321
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 18:22:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 338D8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=D/rABf3e
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 541E31477;
	Mon, 14 Dec 2026 10:22:13 -0800 (PST)
Received: from raptor (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id F293E3F628;
	Mon, 14 Dec 2026 10:22:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797272536; bh=vabzlGVQvNfRM8zBpN4x89yN3TbYqlpk1zl5eMEWMc8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=D/rABf3eOTjMhzYAZ8a6OBnh1D87WACMWYXD+62wNgsmv/o/frOE1Wc96GRurBT+3
	 4hD0yVUgT+UDmva8HalpOLTBLf986mDMMcTFazSoEF/TS7Nxck/viWxx09NLIRWpX9
	 E9LmNXvSx9HSSt8LYgBnGlJ9tc4FEucEatTv3VrM=
Date: Mon, 14 Dec 2026 18:22:12 +0000
From: Alexandru Elisei <alexandru.elisei@arm.com>
To: Will Deacon <will@kernel.org>
Cc: Julien Thierry <julien.thierry.kdev@gmail.com>,
	Mika Tammi <mikatammi@gmail.com>, catalin.marinas@arm.com,
	mark.rutland@arm.com, kernel-team@android.com, kvm@vger.kernel.org
Subject: Re: [PATCH kvmtool v2] Reject invalid --vcpu-affinity values
Message-ID: <ayAz1NHPVPL0eUmS@raptor>
References: <20261130222608.90696-1-mikatammi@gmail.com>
 <20261206160122.39961-1-mikatammi@gmail.com>
 <179703352672.1658812.11205744063832434021.b4-ty@kernel.org>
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
In-Reply-To: <179703352672.1658812.11205744063832434021.b4-ty@kernel.org>

Hi,

On Sat, Dec 12, 2026 at 12:19:36AM +0000, Will Deacon wrote:
> On Sun, 06 Dec 2026 17:01:22 +0100, Mika Tammi wrote:
> > Commit 4c90ccf4c593 ("Correctly apply --vcpu-affinity to the VCPU
> > threads") moved vcpu_affinity_parser() from arm64 to builtin-run.c.
> > There it returns 0 when cpulist_parse() fails, where it returned the
> > error before. So lkvm now ignores a CPU list that it can't parse, such
> > as "foo" or a CPU number of NR_CPUS or more, and runs the guest without
> > the affinity.
> > 
> > [...]
> 
> Applied to kvmtool (master), thanks!
> 
> [1/1] Reject invalid --vcpu-affinity values
>       https://git.kernel.org/will/kvmtool/c/9d878d91b34f

Sorry for the delay, was travelling for work, and wanted to test the patch
first. Good idea with using CPU_COUNT_S, makes no difference now, but:

Tested-by: Alexandru Elisei <alexandru.elisei@arm.com>
Reviewed-by: Alexandru Elisei <alexandru.elisei@arm.com>

Thanks,
Alex

> 
> Cheers,
> -- 
> Will
> 
> https://fixes.arm64.dev
> https://next.arm64.dev
> https://will.arm64.dev
