Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735383;
	b=n+3POIjOmcmZaC1CR5aUAvFzjCuZRFNYSedEpNwQxx+6nOVRWBf5Lkbe7sDmScKmnLle
	 ZNixzgJxi/WZxqRbAQpsuBZ6tZN5/gnK5VSj+dLtL+rg4J+ERdazsabVU8IEXjBXtJUqd
	 o+7MuAbdxc7F8SKYDc8vvIHHEyRBkf5QfP0EbLz8ikkJOPcHW7ZKVPNkl6Wl6zG2PabM6
	 /q8SBrN5tXXaDw+TNiyemy5k6YiJvLn5XQRf1eA4YJlqF1DE4GTPCsInjVQDuyirYfoZ8
	 8HWg5s0Khf7HQCC6um6zFmaP8gj0EIDMqW84sRR7ZM934WXwSP7IYXVR2C000turOuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735383;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4Y5y+hkMTJUPyYytrWsERPM+WqDlwt/4II9Sg23RDgY=;
	b=d6zuKDn3aK4FHj59j9xe1A0s1aEmuxbKe1afo+StrKStUdfeqpnRWWMoEdIsNMp4V9wd
	 SgM/ffWbWIhO/r4EaKY6fv3JD687Mu2O8eT7Kg2v/gWG0ypqXTbC4v2OAtIlXMNMxKpZW
	 wCwj7ZIuDwnonZN7ceMUm46Ub4OA0uAAlCy0Ko9X7HxGBWg3eYSRaEeiKpndmE/AzNfNL
	 2/JAOlT+4N042ivNXkNulRGa29jhvx0bWqHs2gteHCsIc0H/MMuAHOvkgAylspucLmxBL
	 5Bl9pQcTUC4l+47fE9GmJVpRCP2KmqKjgic8GlRMamAaKkPI7yPNKGBZyKh7p7CEl6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dUL+hfjc;
	arc=none smtp.remote-ip=95.215.58.173
Received: from mta1.migadu.com (out-173.mta1.migadu.com [95.215.58.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0989606A336
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 13:09:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0989606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dUL+hfjc
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YI3Sjd9aY6Hrq/i2r/dXWFrf6/TK0UlvD2G3obEztIQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796735380; v=1; x=1797340180;
 b=dUL+hfjcamMjXANYS3i5juvL1HtskhGSInMbE3b3Q5rIzvWtmXZuIxy5Ipc/9tBOVj8lKJLn
 2slCf5g+8VSTcAd5LSlm9SAH7V1cMbcNBs51uGISts5gAHI3U+kvxNOr7qBGWUgoFxvCizeA0sH
 UvlPDMrGxRyFNVMzJ/PJWL0o=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d0c1ab26e4f75b21;
	Tue, 08 Dec 2026 13:09:40 +0000
X-Mizu-Trace-ID: d0c1ab26e4f75b21
X-Migadu-Flow: FLOW_OUT
Message-ID: <ad84020b-eb2c-4707-ad3f-264e1fe1d27c@linux.dev>
Date: Tue, 8 Dec 2026 21:09:34 +0800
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
Cc: cui.tao@linux.dev, Jason Wang <jasowangio@gmail.com>,
 =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
 Stefan Hajnoczi <stefanha@redhat.com>,
 Stefano Garzarella <sgarzare@redhat.com>,
 Bobby Eshleman <bobbyeshleman@meta.com>, virtualization@lists.linux.dev,
 kvm@vger.kernel.org, linux-mm@kvack.org, cuitao@kylinos.cn
Subject: Re: [PATCH v4] vhost: account the per-device kernel allocations to
 memcg
To: Mike Christie <michael.christie@oracle.com>,
 "Michael S. Tsirkin" <mst@redhat.com>
References: <20261203120106.2607381-1-cui.tao@linux.dev>
 <20261203124505.2613641-1-cui.tao@linux.dev>
 <d5046f1c-6a04-45dd-b46d-47e21cefd6d3@oracle.com>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <d5046f1c-6a04-45dd-b46d-47e21cefd6d3@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, Mike,

在 2026/12/4 06:11, Mike Christie 写道:
> On 12/3/26 6:45 AM, Tao Cui wrote:
>> From: Tao Cui <cuitao@kylinos.cn>
>>
>> Everything except the worker struct is allocated with plain GFP:
>> the per-vq iovec and log arrays at VHOST_SET_OWNER, the memory table
>> at VHOST_SET_MEM_TABLE whose size follows the user supplied region
>> count, the pending message nodes, the vhost_net/vhost_vsock device
>> structs with their fallback to vmalloc, the vhost-scsi device struct
>> and its vq arrays at open, the per-vq tag bitmap and command pools
>> sized by max_cmds and inline_sg_cnt, the target array at
>> VHOST_SCSI_SET_ENDPOINT, the vhost-vdpa device struct and vq array,
>> the per-asid allocations, the mapping file, and the GET_CONFIG buffer
>> sized by config.len.  The worker has been accounted since the
>> vhost_task conversion.
>>
>> A container that can open /dev/vhost-net, /dev/vhost-vsock,
>> /dev/vhost-scsi or /dev/vhost-vdpa, which device plugins hand out
>> with passthrough, holds roughly 150KB of resident kernel memory per
>> device after SET_OWNER, and a vhost-scsi device holds a few hundred
>> KB more once its per-vq command pools are built.  Charge the rest the
>> same way the worker already is.  Per-command allocations in the
>> request path, the per-entry IOTLB map nodes, and vhost_iotlb_alloc(),
>> which drivers/vdpa also calls, stay uncharged.
>>
> Why aren't some of the IO path allocations changed? For example for
> vhost-scsi vhost_scsi_copy_iov_to_sgl()'s alloc_page? If that uses
> GFP_KERNEL_ACCOUNT will it be charged to the cgroup the vhost task
> thread is in?

Yes, I think the vhost task is created by the device owner at SET_OWNER and inherits their cgroup, so an ACCOUNT charge from the worker would land in the opener's memcg.

The I/O path allocations I left out on purpose: the copy_iov_to_sgl() bounce pages are transient (freed when the command completes) and they only hold a kernel copy of data that is already accounted on the user side, so charging them would roughly double-count a command's footprint while it is in flight. This patch was really about the buffers that stay behind per device.

Please correct me if I got the reasoning wrong. And if you'd rather see the payload side accounted too, a small follow-up is easy enough.

Thanks,
Tao

