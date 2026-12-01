Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137566;
	b=0NARAVQWMe5O8P6yTgl84J4/CoXw6tDtG9X1Ygv4MY2MLBL1ebc3FA3rS+BkPD5G3qB+
	 JNB2MqjJ2YpMh0/0bH2GddSCi9ay/IqCxPbkBrJ7NLSp2uwFq+kA5ZAQFBIxfRscEkhyd
	 9EzkdvkqsbbmGZmlAHqVNPWhuAgIChNCSyNTF5VLhOZd88xRwAlkDzGUbgcnaqMZZSrdh
	 CenhD2nB5mS6TVtdVsJRoasjsIVxLwjA+qdpwajLmH7WxIu/g5ADRebWEETeyYhJ8s6kz
	 qNl+8QJeD8o9NCZa/eYk7dxrQ+fvLlanXnNJfHeieTdlBTClflgHi2vIcAG3etvjf8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137566;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=uumvlFxtpPdGb2czR47M4foeNZ4pAuHjD3Dbf9Wo4Ko=;
	b=RhwPt0FFXhRCIfZkhQCbrbN98xQTPqA4I3i8eMD8OYJMypUXkNmRc7RbiBrVOJp857ih
	 zcAlMbxdd/BqcKsPDZboBB6rZrE2hjj6OPVBxPzKy5bn0rxtt9LX/UawLrgkgjjXqQciB
	 +ABEQ4CLnGxGiwTm40nCoV0PW+gcuj2cLeLRFVfcxZh43HSddBtT1ebcQTwmxdgM8MueH
	 h+dCYZEKQG3UZB5LwyNGw16zwu2ZZ90SFrztfr381hxEMfl7YZ1CRX0aaLsgeN1xLmkxM
	 L3QiAVSBz+mjhkz4ChAQUnZiI017EuXAVe78pCDVd8g5/T6aQgGx5GO6rl43y0a7GMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Fugq0GFI;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B2E7606A320
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 15:06:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B2E7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Fugq0GFI
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3784F152B;
	Tue,  1 Dec 2026 07:06:02 -0800 (PST)
Received: from raptor (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 277B53F7D8;
	Tue,  1 Dec 2026 07:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796137565; bh=m47dKSi/Ykic1p9nNJPyIK6aG9loPYiFHBI1sw9sZi8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Fugq0GFI4qfwhFzHXmBW0Yx3vD0tKJ2EGoRp1tSFFhB9ZqY38nztRkKEDRG7sWp2Q
	 5f5h4Vfio2b0APUiXchZLQ2eeASRYWAH9bceyYnMqtla4QZPuZo6VhPw7vv03LsdUu
	 aHz2H5Q1+G2XkCozJp1dbTLxuUh2ld4uyZmSmpko=
Date: Tue, 1 Dec 2026 15:05:59 +0000
From: Alexandru Elisei <alexandru.elisei@arm.com>
To: Mika Tammi <mikatammi@gmail.com>
Cc: Will Deacon <will@kernel.org>,
	Julien Thierry <julien.thierry.kdev@gmail.com>, kvm@vger.kernel.org
Subject: Re: [PATCH kvmtool] Don't ignore a --vcpu-affinity list that can't
 be parsed
Message-ID: <aw7iVxROB3oW3nzX@raptor>
References: <20261130222608.90696-1-mikatammi@gmail.com>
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
In-Reply-To: <20261130222608.90696-1-mikatammi@gmail.com>

Hi Mika,

On Mon, Nov 30, 2026 at 11:26:08PM +0100, Mika Tammi wrote:
> Commit 4c90ccf4c593 ("Correctly apply --vcpu-affinity to the VCPU
> threads") moved vcpu_affinity_parser() from arm64 to builtin-run.c.
> There it returns 0 when cpulist_parse() fails, where it returned the
> error before. So lkvm now ignores a CPU list that it can't parse, such
> as "foo" or a CPU number of NR_CPUS or more, and runs the guest without
> the affinity.

Sorry again, rebasing error on my part :/

> 
> Return the error again, so that lkvm prints its usage and exits.
> 
> Fixes: 4c90ccf4c593 ("Correctly apply --vcpu-affinity to the VCPU threads")
> Assisted-by: Claude:claude-fable-5-2
> Signed-off-by: Mika Tammi <mikatammi@gmail.com>
> ---
> Tested with nixpkgs' kvmtool package at kvmtool master (4b4aceb1dae7)
> on x86_64 and arm64 hosts. With "foo", "3-2", "2-" or a CPU number of
> NR_CPUS or more, master runs the guest with the VCPU threads on every
> CPU. With this patch, lkvm prints its usage and exits with status 129.
> A list that can be parsed, such as 2-3, sets the affinity as before.
> 
> This doesn't depend on "Set the VCPU affinity with sched_setaffinity()
> (for musl compatibility)" [1]: it applies with or without that series.
> With both, a static musl lkvm gives the same results on x86_64, and
> still boots a guest with --vcpu-affinity 0 on QEMU rv32 and rv64 KVM
> hosts.
> 
> [1] https://lore.kernel.org/kvm/20261130220543.70217-1-mikatammi@gmail.com/
> 
>  builtin-run.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/builtin-run.c b/builtin-run.c
> index f06231e..df54619 100644
> --- a/builtin-run.c
> +++ b/builtin-run.c
> @@ -197,7 +197,7 @@ static int vcpu_affinity_parser(const struct option *opt, const char *arg, int u
>  
>  out_free:
>  	free(cpumask);
> -	return 0;
> +	return ret;
>  }

I can reproduce the bug with an invalid cpulist. Would you mind adding a pr_err
statement when cpulist_parse() fails, so it's easy for the user to figure out
what went wrong, something like:

diff --git a/builtin-run.c b/builtin-run.c
index f06231e382ad..80589e838665 100644
--- a/builtin-run.c
+++ b/builtin-run.c
@@ -183,8 +183,10 @@ static int vcpu_affinity_parser(const struct option *opt, const char *arg, int u
                die_perror("calloc");

        ret = cpulist_parse(cpulist, cpumask);
-       if (ret)
+       if (ret) {
+               pr_err("Malformed or invalid VCPU affinity cpulist '%s'", cpulist);
                goto out_free;
+       }

        kvm->vcpu_affinity = CPU_ALLOC(NR_CPUS);
        if (!kvm->vcpu_affinity)

Feel free to come up with your own approach, this is just a suggestion.

During testing, I was able to find another bug, cpulist_parse() returns 0 for an
empty cpulist, which means that command line invocations like --vcpu-affinity=''
are accepted, and kvmtool fails later, when setting the thread affinity.

This is the fix I prototyped locally:

diff --git a/builtin-run.c b/builtin-run.c
index f06231e382ad..fd3afc1fba86 100644
--- a/builtin-run.c
+++ b/builtin-run.c
@@ -176,6 +176,11 @@ static int vcpu_affinity_parser(const struct option *opt, const char *arg, int u
        int ret = 0;
        int cpu;

+       if (strlen(cpulist) == 0) {
+               pr_err("Empty VCPU affinity cpulist");
+               return -EINVAL;
+       }
+
        kvm->cfg.vcpu_affinity = cpulist;

        cpumask = calloc(cpumask_size(), 1);

If you wish, you can fold it into this patch, and reword the subject to
something along the lines of 'Reject invalid --vcpu-affinity values'.  Or I can
send it separately, whatever works best for you.

Thanks,
Alex
