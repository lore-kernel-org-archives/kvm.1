Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798816376;
	b=2q41Z2Q9Ic7HkXy64qMHfNv1kiWjIY9Wbk0+UxAJHqfmawizanrkFdkGdBqD/hZqBOHh
	 Eqrf6Di+TFOrVJw3/IRudcJNB1CxJalgz6QnydZlnP+EPSzcoXdedSyAP8aZ+2yxCBmF5
	 hLfgD/pNeUwnyTiJI7jDEwc5i6LOatZLnmZ1nntfU6ybO7k+rjwnQgelfafWpMd+JXR9C
	 GnIKYtZ1uhs1FHeGqoC9iy2f+nAZmB/4PxpWuCSiDPPqO1hNT+dFmFc5Hb0XsOTghiDPn
	 fdSjAvYBPqnhuO6foj71kgyse0Q8yTaFCx3q34PQtpCl84JVSNJa9fUsUeZRGqGibCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798816376;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=cyh9GNwkSeiWX8VVWJet6cmrStrv1Y1BhHYKMAKCy08=;
	b=FEeZ1xd1b9BDxi08mzfRNHq3c24hiiVdgZ7iD3ajuLlEQCfJaP96X5zupHZDURgGE50o
	 FyqknQ/NvL7zW3jT+fiNY6R+GfFQVMKTVAa/YBK5NPO/GnnwlTQus4I1ve9S356caYVA7
	 HhID/7SZ3v+xr+8R3z612nRefr5fCU6AF6x3oh0LKY+zW/kkgA9u8qxA27Fb/SXEuYy6S
	 Sg3PDAGPfwGoshi1JNMQI8tMv6wBSPoDP97QYkWfPqSnt0m2xYqRZAIgOhceV59nOelJx
	 neG0EKqXwtk/OTOxYBuZmOdRn7Swiy3pvD78d5P45PF2USpYpAZpIuldAmJUhjVt7wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Pg1Q6GHa;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A85606A31F
	for <kvm@vger.kernel.org>; Fri,  1 Jan 2027 15:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23A85606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Pg1Q6GHa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798816374;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cyh9GNwkSeiWX8VVWJet6cmrStrv1Y1BhHYKMAKCy08=;
	b=Pg1Q6GHa/yixCgBRqnh0br903gn8AXOXCCwsds9RRDDg9N4GC8aBKVL5DN/sj1yM40B6Wy
	I5P6ODipAuPg75kzzTlQ278WX7O0ZJrKZ/Uo0t/n9HhA3L1NnfNxIVFDiy4qMAX3TOvSmW
	1AJ6rxgAfzP63lWLx1yhvocayOxcBGk=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-135-y7rlwUKnPMm3fvKRRV0_nw-1; Fri,
 1 Jan 2027 15:12:50 +0000
X-MC-Unique: y7rlwUKnPMm3fvKRRV0_nw-1
X-Mimecast-MFC-AGG-ID: y7rlwUKnPMm3fvKRRV0_nw_1798816369
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DC4D81956080;
	Fri,  1 Jan 2027 15:12:48 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 48CF537535;
	Fri,  1 Jan 2027 15:12:45 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: Yu Ding <dingelish@google.com>
Cc: qemu-devel@nongnu.org,
	kvm@vger.kernel.org,
	Sergio Lopez <slp@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>,
	"Michael S . Tsirkin" <mst@redhat.com>,
	Richard Henderson <richard.henderson@linaro.org>,
	Marcelo Tosatti <mtosatti@redhat.com>,
	Zhao Liu <zhao1.liu@intel.com>,
	Xiaoyao Li <xiaoyao.li@intel.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Michael Roth <michael.roth@amd.com>
Subject: Re: [PATCH 0/4] hw/i386/microvm: Keep PCIe MMIO64 below TDX/SEV attribute bits
Date: Fri,  1 Jan 2027 16:12:33 +0100
Message-ID: <20270101151233.2272752-1-pbonzini@redhat.com>
In-Reply-To: <20261223043827.2150645-1-dingelish@google.com>
References: 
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

Queued, thanks.

Paolo


