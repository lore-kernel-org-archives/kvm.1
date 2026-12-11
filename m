Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988460;
	b=LudJJukR+31+RUNE0Pq4FLWooQWyQhdhm6RPwUWxP9frOsVuh2jg8O4eOh62DmiDmqow
	 Mn5pfmZtoklu3Hrsru2CjdaOwhJbQ0nVH0dNa1PkqZr8Do5lvgEgpAmk2CRC9OA5cPUdE
	 kGOidC4W6wObK/pynPuflmRDSJbnGjjZl8RrTz4urC4h99MhJesYbFOl8u84IH8FfJUKo
	 LFhmw9vAzq2RCrXs607wIGOW1m071ZdYMEp4bqv/shvw6UHu1Xh0BIkcHsXb9QqlkI/JN
	 Tx0YFYsWZTwn+iy+DBAqke8A4hN1nBFQ2nHctrhBoSuzqKua9IOyA4+70bAwguaTFgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988460;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=93Aoq5TkVHrzFWTbvDhbLr5HcPDop3pV9t6ECSy8Bww=;
	b=z4yff+vhsT2tJ6VoWxNJIw7PBUc6Ej0ndKIEcfMJDcQ6TJ7179z7xrIAowuhitFDZEx4
	 zf0jPi/6DvCCW29MC4KPxz3CE5Ce9pTcz83etrVr2lhVQgj7U8Jycw0ovQILe+CDvnt6t
	 P87G6BGXu8RwWX0vjqWnwWAGNtjxAOd+GezAb4ekGftYWVcnTNchzbH4hY3PkeDqgq2Yr
	 pLIaZueioO9zgmRaUqOvavyU5Hnb/AbalUvbqx+3wPT0slbPGUfN1aPkYAtAnaWLPpgpv
	 QKkh5SZnccjXxly/ny2JCAnmwU3WLBOgv0M/SVmYHxEFr/Yu/XSHhELs9jHa7e4BhMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VVlaoqWy;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="Jg7gf/NE";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C96DB606A31D
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 11:27:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C96DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VVlaoqWy;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Jg7gf/NE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796988458;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=93Aoq5TkVHrzFWTbvDhbLr5HcPDop3pV9t6ECSy8Bww=;
	b=VVlaoqWyqRhXV7ZK1eprzDvIpqPVMouW3DdcqcHyGFTCtneRH/VdGMgwsu/IzNPC7hjRKG
	IPNmp0XgFo4k9lDNVPiegF/e6tyHA0FjTBCmMcal6VM11PK3RpfZ4lyGDC101v5hfUBLxS
	hmRwsOKDThCUHVITE92PQ4WPXmUo5yw=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-402-NCHWdBYTOKO_uM_4HmlkPQ-1; Fri, 11 Dec 2026 11:27:37 +0000
X-MC-Unique: NCHWdBYTOKO_uM_4HmlkPQ-1
X-Mimecast-MFC-AGG-ID: NCHWdBYTOKO_uM_4HmlkPQ_1796988456
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4bbc86e1eb0so442817f8f.0
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 03:27:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796988456; x=1797593256; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=93Aoq5TkVHrzFWTbvDhbLr5HcPDop3pV9t6ECSy8Bww=;
        b=Jg7gf/NE4LDJWS/qAGZ8+7tQDo+obHFv4JbyLn2A3e17Fzln30Vac65/yvb6MewIMI
         xPzYpdtHSrqMGbyAJ7P+g1TlH4SuovaGOB7NdANiXZITLinUfzmfFYi6hckFjQwS323X
         Ci3YzfV/sjIue2Bw+B1cb5/2arKzASgMlH7iJ1ju4G+ytMZ8Z+z2wV1pT/0+usKnpaJj
         hVS7Q1e02tpdLMVGPQHiiQETEo12oq4LkmhHUPTxFq5kciDtxgOWALkv//d6jIHghR1t
         NZ8YNitvRnO+IKAFPSeGqSamKP+J0utpckW8hSdovvahX0uKj0c2q/ymQZMyVG4kBlHH
         gCww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988456; x=1797593256;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=93Aoq5TkVHrzFWTbvDhbLr5HcPDop3pV9t6ECSy8Bww=;
        b=omW6a5bK/tc4NgYdw9svXGZPlRqTNn9Sfm/2W4reeMNn26EjiGNgq3RfTBblJMxpab
         bc9IcqMmGYeVTNYtfdWq7kOeM7ekKtVLxrrM5qAEOceb1jB+/yNeuhrFEzus1qZD5RNU
         aQuv5tTiPjvQ4gBgh5i6j/xppUjgRafh10mejmUgzLdxhDql7dAmmoSilADvlE0bffJN
         6P+1BIzwDA+o9GjenGDCzc6yf+wdyF+Hlhx2jQRkNFUSrrmmIajH9GHPke/Hc8ignSDJ
         iDM1uKQNbSioWuz0GYMoBYJDMEHmDtisqb7cHloDruxyst8WYOrEsExwR6fhMSCL9Lw5
         uxmg==
X-Forwarded-Encrypted: i=1; AL+hErH0NW58ppwezzLtgckuW1dGdH+hV+XljyNNcNp0qkRRdv2QP3Nv7P4RQ7t3zCgcuX0+/wg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8cIX01c3L5btGAOu234LXydHj12wcsMqSCe7M2BVJOxoCGi0qk
	jRvQ6jlRyPGhVrwjD0Bp/TmnguCWHcbmDekvPyGrJDaSMFn+gZGnYjruYPMXdVdZ+DSqbpVCmOU
	sE4Y6LLb3F/h9Bt3BdRpqyqs0NSDKQVih+M9C96ri364jr0vIH45fLg==
X-Gm-Gg: AZFdTZea0hPXXZY56QXH2Un4Pg3+HwLeOoUaiyzOiD/lrNDTIHg0EkK5g7BAbKkXq4m
	f6lbFvesWYm3tCdbTnWyzj8dNHLLWK1QL2wkxPWKXYa3pxuBPxJas9CtfKrED6mottwkXoXHvPG
	z7OrmpSBxhOyvu7ZAq+unNvSeK3OdvFbftr0OLBhTZ+qTn7zDo5BVsS4QoQwlRM4whbpv4R64V5
	lrDlgft8ECB1slcmRZaSDasBzW0b82en2kvIwJXgdIC8EaAeq2c7Esyw07q47qmnfkoy0EdXAK5
	Iw52824u8eaY3eO6Ff4Na0TZp/fbkLywRjOqy91CcnpjUHr1hzY8ZoxoFDN/E1EsvoUrRxRFKSg
	oI505cPM9iMTnJv3ncAn0sWOuIi9DYOr6kDLscjPb95m/2QTS6BPiog==
X-Received: by 2002:a05:600c:46c6:b0:4bb:efbd:20fb with SMTP id 5b1f17b1804b1-4bc27baadd5mr43073415e9.32.1796988455949;
        Fri, 11 Dec 2026 03:27:35 -0800 (PST)
X-Received: by 2002:a05:600c:46c6:b0:4bb:efbd:20fb with SMTP id 5b1f17b1804b1-4bc27baadd5mr43072715e9.32.1796988455422;
        Fri, 11 Dec 2026 03:27:35 -0800 (PST)
Received: from sgarzare-redhat ([80.116.143.202])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm43091955e9.6.2026.12.11.03.27.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:27:33 -0800 (PST)
Date: Fri, 11 Dec 2026 12:27:27 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Stefan Hajnoczi <stefanha@redhat.com>
Cc: Stjepan Poljak <stjepan.poljak@gmail.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, 
	Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, John Fastabend <john.fastabend@gmail.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	Joel Fernandes <joelagnelf@nvidia.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, bpf@vger.kernel.org, 
	netdev@vger.kernel.org, virtualization@lists.linux.dev, kvm@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/2] vsock: Let the host load BPF programs into the
 guest
Message-ID: <axvdNjKUA4alMj0l@sgarzare-redhat>
References: <20261210185254.555018-1-stjepan.poljak@gmail.com>
 <20261210213738.GC401640@shajnocz.csb>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261210213738.GC401640@shajnocz.csb>

On Thu, Dec 10, 2026 at 04:37:38PM -0500, Stefan Hajnoczi wrote:
>On Thu, Dec 10, 2026 at 07:52:52PM +0100, Stjepan Poljak wrote:
>> This series lets a VMM trace a guest kernel with BPF from the host. The
>> host sends bpf() commands over vsock, a loader built into the guest
>> kernel runs them, and the host reads the programs' ring buffers
>> straight from guest memory. Nothing runs in guest userspace, and events
>> cost the guest no exits and no copies.
>>
>> At boot, after the late initcalls, and if the command line has
>> bpf_loader.enable=1, a kernel thread connects to the host on vsock port
>> 191 and answers requests in turn: run a bpf() command through
>> kern_sys_bpf(), as the light skeletons do; give a ring buffer's pages;
>> or close an fd a command returned. The protocol is in
>> include/uapi/linux/vsock_bpf.h.
>>
>> For example, to load an empty fentry program, Hearth sends a le32
>> length of 164, then this request:
>>
>>    off  field                     value
>>      0  op                        1    VSOCK_BPF_OP_BPF
>>      4  arg                       5    BPF_PROG_LOAD
>>      8  attr_size                 112
>>     12  nr_bufs                   2
>>     16  bufs[0].attr_off, .len    8, 16    insns
>>     24  bufs[1].attr_off, .len    16, 4    license
>>     32  attr: prog_type           26   BPF_PROG_TYPE_TRACING
>>           insn_cnt                2
>>           insns, license          0    filled in by the guest
>>           expected_attach_type    24   BPF_TRACE_FENTRY
>>           attach_btf_id           the BTF ID of the traced function
>>    144  buffer 0                  r0 = 0; exit
>>    160  buffer 1                  "GPL"
>>
>> The loader copies the attr into a zeroed union bpf_attr, points insns
>> and license at the buffers, and calls kern_sys_bpf(). A shorter attr
>> reads as zeroes, and a longer one is taken if its tail is zero, as with
>> bpf().
>>
>> A whole session, for one tp_btf program that writes each exec's comm
>> to a ring buffer:
>>
>>   host (VMM)                              guest
>>                                           kthread: connect(2, 191)
>>             <---- vsock REQUEST ---------
>>             ----- vsock RESPONSE ------->
>>   BPF_MAP_CREATE, RINGBUF 64 KiB  ------>  kern_sys_bpf()
>>             <---- map_fd ----------------
>>   OP_RINGBUF map_fd  ------------------->  bpf_map_get_pages(),
>>                                            keeps a map reference
>>             <---- 18 page addresses -----
>>   BPF_PROG_LOAD, insns + "GPL"  -------->  kern_sys_bpf()
>>             <---- prog_fd ---------------
>>   BPF_RAW_TRACEPOINT_OPEN prog_fd  ----->  kern_sys_bpf()
>>             <---- link_fd ---------------
>>
>>                     events: no messages, no exits
>>                                           exec -> program runs,
>>                                           record in the ring buffer
>>   reads the producer position,
>>   the record, and writes the
>>   consumer position, all in
>>   guest memory
>>
>>   OP_CLOSE link_fd  -------------------->  close_fd(): detached
>>             <---- 0 ---------------------
>>   OP_CLOSE prog_fd  -------------------->  close_fd(): freed
>>             <---- 0 ---------------------
>>
>> Each request and reply is a le32 length and the struct, one at a time.
>> The ring buffer's pages stay allocated, for later programs too, until
>> the host closes map_fd.
>>
>> Patch 1 adds map_get_pages, a map operation that gives the struct pages
>> mmap() would map, in the same order; ring buffers implement it. Patch 2
>> is the loader.
>>
>> Tested on x86-64 under KVM with Hearth [1], a small Rust VMM whose
>> vsock device is the host end:
>>
>>  - tp_btf, fentry and fexit programs, several at once, sharing a ring
>>    buffer;
>>  - ring buffers of 64 KiB, 4 MiB and 64 MiB;
>>  - loading, attaching, detaching and unloading programs while the
>>    guest runs, from Hearth's QMP monitor; a reload is the new programs
>>    loaded and attached, then the old ones unloaded, and a load the
>>    verifier rejects leaves the running ones as they were;
>>  - cost per event in the guest, against a 671 ns getppid(): an empty
>>    fentry program adds 27 ns, fexit 45 ns, tp_btf/sys_enter 57 ns.
>>
>> Prior work: Leonardi et al. [3] inject BPF programs from the host
>> through a guest agent on virtio-serial, which forwards their events;
>> virtio-trace [4] spliced ftrace pages to the host through a guest
>> agent too; and Joel Fernandes suggested the VMM pass BPF programs to
>> the guest for paravirtualised scheduling [5]. I found no loader in the
>> guest kernel.
>>
>> Why not an agent, then? It needs no kernel change, but needs a working
>> guest userspace, starts only after init, can be killed, and copies
>> every event out. Nor is the guest's userspace always the host's to
>> change, as Joel Fernandes noted for Android guests [6]. Here the guest
>> kernel cooperates once, by building the loader in.
>
>Someone who can use this feature has a great deal of knowledge and
>control over the guest. I think this should be done in guest userspace.
>Production kernels probably won't build in this feature for security
>reasons either way.

I agree on this. If you really want to avoid a guest agent, then maybe 
it's better to have a dedicated virtio device where the guest owner has 
more control to load it or not...

>
>> Questions:
>>
>>  1. vsock, or a dedicated virtio device? I wrote that first [2]; it
>>     works the same, but needs a device ID and VMMs that implement it.
>
>A protocol that runs over vsock makes sense to me since it is much
>simpler than adding a new virtio device type and there is no need to
>interface with a kernel driver subsystem here (e.g. net, audio, block,
>etc).

... but yes, this is the price to be payed. So, I agree the vsock + 
userspace agent sounds the best approach also to me.

Thanks,
Stefano
