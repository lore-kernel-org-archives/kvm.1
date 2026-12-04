Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413759;
	b=wShWoEyN/rZuZ5c1S95TT1l22giyg4QtbhNHovboslBdOVMpYKziRMJCcNDdFK67CiCe
	 fSR4PsCYGyuUuY++2aNqSs+AXbHIbfrcdUiQPmzSZxqNmZ7IAhMRSgALwcWwS4qa92DKO
	 y3eEmbRkeplEgQywCt2QlMbKysOc1w7x8mKoZuSnoFKDYospbuFGhSqZBBvLQhwHqqt/0
	 DewJZjaY08fMQkv03hPbOn4/3ids1BjbSL65fpIPvu4llGNZTkZMMchCPSpJkgQZEWUYY
	 wNnqL2FfInRMRy+oMfb46s9n/oIjFhKxZ7/Tt44zGSsqMvJ3MJDqfWafEsrfXo0LvSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413759;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=bF0t4OsQQJ2DVmFwfIpnIEsU8RHvNIXseQ4ByfbAdVQ=;
	b=Kb3ycpUkZZ/KhMBIDYeB8QXXc85x4T0xInj3siVQ6odtCCVv8mIKcfWJWdIyugsIMnAe
	 X6nU9/mRK3byggHlIubFwGp+0VqI3UEFEADTVbcQB1ksaf7MZZ6BnkSGZWEf0xlPDrGKg
	 tOyJ9G1WCw1KhhpDvKRkPs2IxJOfhCvn0Q6/Ymneno0gD/dMuO6VlwRq2jUM2WRvACfzg
	 ZJQSWol7nORpv5QMO5V1n1R1aV7yOLE8c+ZEyQUq8Jia/KaFntVa90MoBbWcH6QjFHkDD
	 Mi7LDIMYioAWhkjGT8D80d2My9kGyFukHVicEazH8EPEOhvSqMrm4Q4e3/8zQD66YYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=hcuq1c34;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F00C606A682
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 19:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F00C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=hcuq1c34
Received: from eig-obgw-5004b.ext.cloudfilter.net ([10.0.29.208])
	by cmsmtp with ESMTPS
	id ZTnVxraXz4vCDZZHSxoSoV; Fri, 04 Dec 2026 19:49:18 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ZZHRxaYE0DPUgZZHSxkbRy; Fri, 04 Dec 2026 19:49:18 +0000
X-Authority-Analysis: v=2.4 cv=LeQ86ifi c=1 sm=1 tr=0 ts=6b13193e
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=Byx-y9mGAAAA:8
 a=BSsarqAAfOKWU70jPawA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=bF0t4OsQQJ2DVmFwfIpnIEsU8RHvNIXseQ4ByfbAdVQ=; b=hcuq1c34QU7RJr0rnJlbY8Q3Ez
	UQJUWz/lYLxTXeCFo3WTvxxyGOXcHUIFiFttKCODyW/73WdcBhTCUTyLHkHQPG7X1QWBIgKMevBwp
	nEMfoeJ0/zKn57CGNUGqGCRJgnMQ9DDTIR6yDRWNfnHY2CW+kLbO1M81Xf5boGWx00HwxQ1WinMvK
	bwLgPR7NSJw6xVbU9fPTZ4ym6TfhOzexfA1xc7/LaX48UTq+bkIvlPlfk3wCk6OEnQwCRp77H8i8c
	N6TOUNKzEeC+DPqUkc+BmdBkAQ+C65OPL3wcO4qo0ve0tAtRHwtxXOSlq23D3C+TE9L20v6O2wW+J
	SKM772Zw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:40168 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xZZHR-00000003LhG-1s2Z;
	Sat, 05 Dec 2026 01:19:17 +0530
Date: Fri, 4 Dec 2026 11:49:16 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Pengpeng Hou <hppiscas@163.com>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	linux-watchdog@vger.kernel.org
Subject: Re: [PATCH] powerpc/booke: use IS_ENABLED(CONFIG_BOOKE_WDT) for
 WatchdogException
Message-ID: <f22bcb6e-1c0f-492b-b15b-d32e9e4d6b26@roeck-us.net>
References: <179635170533.74470.14039483594135636314@163.com>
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
In-Reply-To: <179635170533.74470.14039483594135636314@163.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xZZHR-00000003LhG-1s2Z
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:40168
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 6
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfL+BC3Q+4bi02k8LyV/nuagFp0HNOxVd6vI5BpQ3ZGioBmHdazHx+udFnAvF2Jcq/YSDqWoKhstH3q8TJOWsmKFAWcCOOpM1yHne7TWz1NFYwZBR8vL1
 ep6PWPyZV7RHkeqr1EBv7thOLFUe6jdz1QTgCA0Y20s40KeW3XN+bqGa6xka8Yymtp7Lkr3ZSySw6JXNP9OLoeayEEZ2dGUDTwY=

On Fri, Dec 04, 2026 at 10:35:05AM +0800, Pengpeng Hou wrote:
> A modular Book E watchdog driver can enable watchdog interrupts, but the
> exception vectors and kernel handler currently depend on the built-in
> spelling of the driver option.
> 
> Include the matching exception handling for module configurations too.
> Keep the vector, C handler and KVM dispatch guards consistent.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 609af38f8fc0 ("powerpc/booke64: Critical and machine check exception support")
> Fixes: 6328e593c3df ("booke/bookehv: Add host crit-watchdog exception support")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Applied.

Thanks,
Guenter
