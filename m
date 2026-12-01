Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.19.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116290;
	b=gQSl76yda35GtioWKnU2u9YCvG06G2HGD5XPADYBNmybNpQPCDBcKtT2AbW8m9U0B3Wo
	 fED3A9qrTQt4PPxZ9yx3WFfHWwDwyvYwNcLcIfNsBMFEwlaH7eHox/mZghT6rjI9O3wp9
	 BMIuFHA8ZqMPkZU5a8Vt8r/of8jXe968qMsEsW9MdJVatg8gJwGMMqnZlajaC6PdFZXZF
	 XGdR7N14eLXOefHIxnVUeDNkv+u9pJYVhCoVFHAxzkBSP0aO3l8LnqttR/j1F/yKDiFhX
	 LYXBj3YvL96CFg7eKWn8M+drfgycRtQ83JFHEb8MxlSoKJ6cmKWh9UWvMVo8S7FyuiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116290;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=DEnNFAYW8RdXVqgCKUUws2VnFmldr+eU9xa1bi8APFA=;
	b=3A/YQ5Kz6MYsYPQ7hhpgBlYKZe/XPN7OqUrAO8FVAwNRRW7dWkDUh8ES9eLnYN0jZlbJ
	 ab7041PQXTPyAxvNyaD7eo0atBsBdfvR+3khRJhWaGJYtvjBBzmWLDrtTXShRXTPHDAeq
	 fRxy7lNMeBVrklUMIANyUDLQ3IHdgYTBBWM+u6zj0ijeECDuDRJzST43O2osF/SoEWUsK
	 V8bchNkmt1Tf3j5g2qyBIU+rlXySmlqEPpX+hz1bc8P+0YTablIgugBxR8nBirECd27ba
	 l2JQSyIm3ko6Uhfx6SzvbmYa/nYa1FBoJJ2PAhhyXNFCFmx8RXyGEdaz46x5QctvTsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinsec.com.cn;
	spf=pass smtp.mailfrom=kylinsec.com.cn;
	arc=none smtp.remote-ip=54.207.19.206
Received: from smtpbgbr1.qq.com (smtpbgbr1.qq.com [54.207.19.206])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC5B7606A320;
	Tue,  1 Dec 2026 09:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC5B7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinsec.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinsec.com.cn
X-QQ-mid: esmtpsz17t1796116221t86a973db
X-QQ-Originating-IP: vL52l8WBeguuA4zWT7Rw0TYwfXmZzWnsKtaMV62zKtI=
Received: from kylinsec-189.localdomain ( [175.0.188.152])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 01 Dec 2026 17:10:18 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 8012552839979731237
EX-QQ-RecipientCnt: 16
From: Hu Xinyao <huxinyao@kylinsec.com.cn>
To: Michal Luczaj <mhal@rbox.co>
Cc: Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio Perez <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hu Xinyao <huxinyao@kylinsec.com.cn>
Subject: Re: [PATCH net] vsock/virtio: Fix sock leak on close_timeout race with peer close
In-Reply-To: <5f11e584-e8cf-4fa8-8fdf-cdc87235fc0a@rbox.co>
References: <580BB20747AD7900+1796014782.205252-1-huxinyao@kylinsec.com.cn>
	<5f11e584-e8cf-4fa8-8fdf-cdc87235fc0a@rbox.co>
Date: Tue, 01 Dec 2026 18:10:17 +0900
Message-ID: <2FB3056DCC961268+1796116217.35099.848-huxinyao@kylinsec.com.cn>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:kylinsec.com.cn:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: OLhjXs3inDfNGrCgmWiUXiGvQ7Iv9+WKkZQypkxLc/RvuGxcwqzFe6Kk
	7cMcDXxfDfRtFRN7CRBqdksRbr8IoaOY60NgHbY7rWg6CL2FcFWvb4OusuYAPeQzmu031il
	//zOHj2cjzv2ncT9WEAVXwoPQEF4ftSBHp7O8JrCBkxK03fNfqftxY8Xeh/CCIqJpir5Rbr
	rU75Z8qEhdr5urpOIRpJKdrV9xcuMyv7nZJlRNdSl6iF2kqn5N0H50L2a+rAwVkLJYRSW6L
	6KXF8DeiyJOmttis7Xh4ZWR3SkM/rSlgmr8tY9nUmK34RdTvtWKJuCrC6APpdfEGez4/KrZ
	sT1sBrma8tVrXBfrI9/BvJBBwfB9Af384SNjelftqxFit3ma8hEzi4Pa59GfAzupnOxzZvE
	6CMNu+B/T2c7BlHnubPcxpPV7DsfyoKknECVloTlj63A620BFxTKrOBNf+hlTyJ5EV2G7wQ
	415SgskiPu0X/FjSsI9BGes7kzOAm/Qu1Wnfet8SKl4UVs1jIkz20M7k4hjc372T/I8tSSO
	K/BnorLLpK+ujeZzn9/7uBZ+grv1NYELNPt8/jRrc5VlNbKV/ldouyofxYQWLBnvcEhAFvu
	X78qMKv8uLMHdSHrWZcyJ0hyTus/Ob1Ui32vQHv8lrK+RDi5SVsJATpbhV2fJMiVV87itnM
	5Yry6fwoGaxPLkNN6Egmqp+74MXSV+EoeDGN2upI+wUfgOHIROTizQWAEnDdhIWiG1w5YVM
	Odju/qD+/UbmXEo6NACnXDZ2USB8OnNL08fM6Cu7L8QiIXzhilnlNGGFiKBDwUu3hw8fJqk
	xcbJSFp2QDxYhEKe0mOxv5KIj9Wl3VYEp2a7Bxse+ghwjegNwGLaL9yNRFa8rAOvJ8om0oM
	Bin8qsHBW7ZvkNEaDtuTndFvPguZbQd0zl5VRd/aF/b1wlCi4oWluPFKGcc68fG8L4Lc3Ck
	/6t1+IRutlGJvcUX3MItRiGyZpYf5KUJZXRFkCLtmztGYnNQLyK4T13u/9BWzC+krCAV+qL
	oqEJGi+2DXoCjO+3ItO6nXblRbmAvVx38u2tzLSA==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

On Mon, Nov 30, 2026 at 02:23:11PM +0100, Michal Luczaj wrote:
> Right, the leak is real. And netdev bot reported it some time ago [1].
> Not sure what's the status of that series, though.
>
> [1]
> https://lore.kernel.org/netdev/179003303663.2160803.2038691427232135222@kernel.org/
>
> > Found during a GLM-5.4-assisted code audit and verified manually against
> > mainline; compile-tested only (not triggered at runtime).
>
> I'm really curious: did you/GLM try to trigger the leak (and fail), or you
> just didn't try triggering it in the first place?

Hi Michal,

Thanks for checking this and for the pointer to [1]!

To answer your question honestly: we didn't try triggering it at runtime
before sending v1 -- GLM-5.4 flagged the window between work dequeue
(clearing WORK_STRUCT_PENDING_BIT) and lock_sock(sk) during a static
audit pass, and we manually traced virtio_transport_close_timeout() vs
virtio_transport_do_close(vsk, true) against mainline and compile-tested
the patch.

Looking at current net / net-next, virtio_transport_common.c still skips
cleanup in virtio_transport_close_timeout() when SOCK_DONE is already
set, so virtio / vsock_loopback / vhost-vsock remain affected. We also
booted a QEMU kernel with CONFIG_VSOCKETS_LOOPBACK=y, CONFIG_KASAN=y,
and CONFIG_PROVE_LOCKING=y to verify the close paths with the fix
applied. Happy to follow up with a regression test under
tools/testing/vsock/ if that would be useful.

Best regards,
Hu Xinyao
