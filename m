Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950309;
	b=mEeH7Nw6SNOZ866MhFIthjWoADhowHBRbheb6IvCp3HN0NHHFYjLQd1tG3/VYspkBqF6
	 Wmvbgq2/6cCZR5/LwbTPh7r9TY7WvsnZMC5Nwijiptgij7pNhZFoOluJy/vexJ+95LQCq
	 Pg+8BdWNViMdJC7IzDqcR9LsJkbOYM1gX+QYJKxEpw6iYUJ3UunZI9adJml1bOYKw4yqA
	 CdfXJME3ZCHD9nSGjRJYzXiJeL3oQTlRuiErsxUwDun4z6XXa7gl2Mq+0+KPTE1IKTPK/
	 E5JrPJYfUx/0L4OE5ZJhFAtyYiDKYpNWvI9PdNXPgDYkeBcQhRPecaWHDN2+7ZPMsoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950309;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q3XF9FGTnSvu00aY7WauTIWXVlCwr+VsJavsmRFydLc=;
	b=Yb/rsej4LR4OsjcyothciQNzpmKAeUsyNkKDOiyBU0nn2pwtL5gRGzMbdVNi2FuypPH0
	 YhSZtWGeXn1krSu3WuOIRYhngBAGqrsckN6JwLsu+RjgT6lUYgh5Qx7H4y7MEinp0Az6w
	 f+L3w5knswyWNzdBxwF/wUoP+Q49Lb5o8QN5ATpCS85DqtQyaXTmk/oAES2odNfajFdJs
	 Rzp+mHNJHwLi1tDZBHaRcR4vT8u7eL1muPtMp0ie7SSYq1KL1GIwqYggAQbWyOPocxYST
	 SlsCM5/W7t3ZCiCNilMLhRa/wMQ6XsvdeA/+u13G8fEC52x1AIp+Ld3uBzQq6QDG6lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hxpgBPNU;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48CD2606A31A;
	Fri, 11 Dec 2026 00:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48CD2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hxpgBPNU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796950308; x=1828486308;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Q3XF9FGTnSvu00aY7WauTIWXVlCwr+VsJavsmRFydLc=;
  b=hxpgBPNU0zV8ydbBqfnu48VSQuE6smM8DHpAjjF8PkkDcHQau7je6sDi
   uGwa/P8V96TGDdC+PYxmzg7f4jOxb+WkA9OP5ZXaboBaftCNAf8obfwlI
   whxRIsX7BmbvQ/PwFa+n6vB95UeRlXq1qgLwZR1ocTBhoaldKv16+o+Te
   5Vmgy/OYpLw6Cz+K2iVyThYK9HjITu48Vml7KMrfD3o1+K0ZUxAZdOUEu
   /4XnUuy9+yYZlR0h3Z57wgTpdm1jhedvoStVTSar1ZuWyNgIl2rmJi3Wk
   jtK2fIUJhU5AZKR1JjSSCY8chUUnnUdnNK95P0YFMBrK1D7OHiYntjQuy
   w==;
X-CSE-ConnectionGUID: wI4qpNc2RGiJIyJfRwHZgw==
X-CSE-MsgGUID: z7QafH2/QxmebEVGQcti5g==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5881676"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5881676"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 16:51:47 -0800
X-CSE-ConnectionGUID: y1Rbx6rjSOSzF1JuoAU2og==
X-CSE-MsgGUID: LKm5CZntTa2oqIEg0CSKCQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17376362"
Received: from emr-371.sh.intel.com ([10.112.106.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 16:51:45 -0800
From: Baoli Zhang <baoli.zhang@linux.intel.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	seanjc@google.com,
	pbonzini@redhat.com,
	kvm@vger.kernel.org,
	Baoli Zhang <baoli.zhang@linux.intel.com>
Subject: Re: [PATCH 6.18.y 0/4] KVM: x86: Fix DR6.BLD regression in guests
Date: Fri, 11 Dec 2026 08:51:39 +0800
Message-ID: <20261211005139.3938532-1-baoli.zhang@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261123121427.2803358-1-baoli.zhang@linux.intel.com>
References: <20261123121427.2803358-1-baoli.zhang@linux.intel.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Greg, Sasha, Sean,

Gentle ping on this series. It still applies cleanly to v6.18.67, which
has a58917a271cb (upstream 719a1d58bf43) but not the follow-up fixes
from the same upstream series, so kvm-unit-tests x86/debug fails on
hosts with Bus Lock Detect when the guest CPU model doesn't have it.

The same commit is also in 7.3.y, 6.12.y, 6.6.y, 6.1.y and 5.15.y, so
those trees likely have the same regression.

Sean, could you ack these for stable? Or, if you'd prefer, reverting
a58917a271cb in stable would also make the failures go away.

Thanks,
Baoli
