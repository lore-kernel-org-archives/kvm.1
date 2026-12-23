Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038424;
	b=lHNl5gXMBHNAeZzDqwPoaFwmev4dIV32+Iz8OzuduA8NF5NAnuHQFOY6gQ/Yu7pU2+p3
	 Z+ZXnckpxz9pKxmPohwsdZ5BzmocXX1joSCHAkSbVeByABFVgWrpuXKN1cM+pNOc2z1nQ
	 8FoeEE9xd8pdYUG5Czj38Ay8eVCHTbuDiAUS6bPS3xPgaO1PfX6yTEj6Ck2c4h/9x5S+c
	 l6CtiMzzUSuNtt0YQ/Z0jaN9j0uQmHuHZ1mR/FaIHc0deKRBmMrgJclMRj1Ead1uTLGOX
	 h2Q9GmP0nVQGA9l4S/gfboNo3TtnuQeschFTP1FwpGud8KipCuNCPB2jV+oXOe3G8tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038424;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=/BHf9569ilDufGkYIdTBPhXKKyUxDZ0u5MJ/bQedEJw=;
	b=kD/mIWTZIPZYjyhexNSU/pBE9gEzEs5aScxjOxxV79C9cmMd6yuQy4q8q8Hi0Aou/MBt
	 +0JDSS+92vkcmU+zl06BRY6e7T1lJo0Y4o4iGD1eYXDDbQ7cRmund8nGjiRSTqb7s9WIO
	 aGIarAJn7tpI8RqaGWpyq+IZHA8CsQAMt+S4TClnlTBnfWfLsB3zV6rHPOhgOIz0gpHhb
	 /5k4z1xrHQVqlr3L64Ov8I10lN4GduAbyi/+V0R2Z3ColNriqKZjPts0TLIU29Ezf7haI
	 T8TZAGW8KvlDaQv0oRXjPf5LnQd+D8iv/ck9qQg4g0eX9Bc6qOCIiJOL14qUhpWqy1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EQuAPDFF;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Se8zgiQk;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E3D606A31A
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 15:07:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78E3D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EQuAPDFF;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Se8zgiQk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798038422;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/BHf9569ilDufGkYIdTBPhXKKyUxDZ0u5MJ/bQedEJw=;
	b=EQuAPDFFpYUa0XQckOxKrtHrtiglx5vE3JTaEwV/LWMr1cGvkDiTFhBVGcB7K6+nj05vN3
	fbyl4+kLErnnB5tlIlquzo7wgtfisHFNHx5c2yzetqD6zLYejB0+vfluBVAPgUUNjk7bCj
	wAVg70LyIPqhyNoyeu4cOQJakjHCJvc=
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-501-xJbXuSUsOBiOSD_rpJ7j0A-1; Wed, 23 Dec 2026 15:06:59 +0000
X-MC-Unique: xJbXuSUsOBiOSD_rpJ7j0A-1
X-Mimecast-MFC-AGG-ID: xJbXuSUsOBiOSD_rpJ7j0A_1798038419
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-560597c981eso18301581cf.1
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 07:06:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798038419; x=1798643219; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/BHf9569ilDufGkYIdTBPhXKKyUxDZ0u5MJ/bQedEJw=;
        b=Se8zgiQk8+qYAEAQ8f5upJmzVGIzt3FASxOVYvcxmKJ9xgcNWuiTL37FQdm1yRBNRW
         6dZtqos1q39ePftApQAIeZKPNDrQrCX27BnF8BsI2U/PoimkiQm7/3AJlPrXnalvI3TI
         Rq+/zWRuogf7VAMbp/55JSnW5V/X2XmpEFSyQPUoSkl6jcBluBBpQmlNvCb/hGSi3AHL
         s5j/6Jc+ZX8/Zu1W01mwbzbt2ChZ0z7XXhcKHQ0I2rb8LCVOprdffeYwqInGYdymKTFm
         izUHa6DwfFVHanOnwsZq8DTOLM9Ann368N8ytt5ral/LUyEmst3D/7LmgdEmiQ/6MphQ
         vvdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798038419; x=1798643219;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/BHf9569ilDufGkYIdTBPhXKKyUxDZ0u5MJ/bQedEJw=;
        b=bSC1tE1eg3hDL8dWLqVHVW25nRoPzkt0cVKBvwww9aSAO2BnB2kXnCx3/hnrY1yF2X
         QG7BLx+XVPbsvmGHpNh3uyQL4QgJ3UAwN4NeT1iB0+pxt55SnJuLX382ruUuxEMUrdcn
         uJabj4odjtoX4n0N/MvDMUPeSeJR5XERwn439QnR2GLopd4gv+NNjex72APvHeDL4ubZ
         F2J2MxWiFFlSyi+7lnTqpTLQNYiJaXASIO5KbTSGRt735OqIQLDH5ca61er2EsW2TD+z
         RWB7t/RR76Gam5fZzXqBTPLHq1rZKClqO8YDJr1TZfMkTXWK2o7+amJvKZr5CHOKp/LX
         PsXA==
X-Forwarded-Encrypted: i=1; AL+hErHnK28CJGFwWo8vpwknKEGZNwPf9MKuQAXPpxMpIsL8YhVy+Ba4buBbK7DCu1jmyVguiZ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHak5mC5iS7tXd0IiOOdgZizE3qLFpIvcKwhsVmBJlDQ0AchIFM
	xD/Ve3eq87gyAum7jIpwsy50Ke/YMNY6rY7qd4sxQWkwDbn0JIsOfKMe3B/dVefk/UxyRuHWq0N
	aoxi+8HGWULncER3dSaflXkwA61cS4jjfqgtTqXOjFHWfiz0IO3z/Fw==
X-Gm-Gg: AZFdTZeuOgwX2HZMwKE4tBW+u1bvDTTZSDRVsbBBpLo1wfdh0fMM2Bxlocgnjvu6eOv
	1kb2uZt4oH2ltRxXfVi7VxQcu85XwLwg50qOhbzQSo4TN/OnERVjvrBDRVC8hrWxpwjtoZyCuxO
	KadbT1KKbBqq7vv2Bfn6kxDEIfaGjAH9ljn5z1GF83qbHGd+o6v6JrbyV72ikvszeVeJNXF2Yt4
	nSHTg+0S4Nm81nvNBoRLhnEmE8yGFS8vMAtfYD3yydcJoOsxHkBBH+wUBYMN7DXecY1TN/vzcAE
	ik8BReFJafRUP1J2s5cgQiRi5umPdMbmeSEVTN11GDVI3lmVT9AsvjPx4L45MPNCV2i/DC7b+UJ
	j3X7HlHxSzO2sGG4mtfZh1vxoSEEPefa+x5XLRsg3UAyZtEUfA6zCEFM=
X-Received: by 2002:a05:622a:34f:b0:535:a5fa:ee05 with SMTP id d75a77b69052e-5608f4a1d8bmr100903061cf.69.1798038418930;
        Wed, 23 Dec 2026 07:06:58 -0800 (PST)
X-Received: by 2002:a05:622a:34f:b0:535:a5fa:ee05 with SMTP id d75a77b69052e-5608f4a1d8bmr100901841cf.69.1798038418139;
        Wed, 23 Dec 2026 07:06:58 -0800 (PST)
Received: from localhost ([142.188.212.246])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a42bb6csm118727481cf.0.2026.12.23.07.06.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:06:57 -0800 (PST)
Date: Wed, 23 Dec 2026 10:06:56 -0500
From: Peter Xu <peterx@redhat.com>
To: William Roche <william.roche@oracle.com>
Cc: "Duan, Zhenzhong" <zhenzhong.duan@intel.com>,
	Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
	"pbonzini@redhat.com" <pbonzini@redhat.com>,
	"richard.henderson@linaro.org" <richard.henderson@linaro.org>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"qemu-devel@nongnu.org" <qemu-devel@nongnu.org>,
	"david@redhat.com" <david@redhat.com>,
	Eric Auger <eric.auger@redhat.com>,
	Peter Maydell <peter.maydell@linaro.org>,
	=?utf-8?Q?C=C3=A9dric?= Le Goater <clg@kaod.org>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Pierrick Bouvier <pierrick.bouvier@linaro.org>
Subject: Re: [RFC 0/1] Poisoned memory remapping may corrupt an outstanding
 I/O
Message-ID: <ayvjkMhuW9AK7lQ3@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261212215858.608765-1-william.roche@oracle.com>
 <856eef30-917e-4b75-8f76-f5871f2bc4de@oss.qualcomm.com>
 <DM6PR11MB4010E8AC96D9DBB1D9BD87FC925F2@DM6PR11MB4010.namprd11.prod.outlook.com>
 <f84ce5df-918d-4c96-a12e-9dcdbf67c800@oracle.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <f84ce5df-918d-4c96-a12e-9dcdbf67c800@oracle.com>

On Tue, Dec 15, 2026 at 06:10:08PM +0100, William Roche wrote:
> Thank you very much Duan and Philippe for looking at my description of the
> problem.
> 
> On 12/15/26 09:05, Duan, Zhenzhong wrote:
> > > From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> > > Subject: Re: [RFC 0/1] Poisoned memory remapping may corrupt an outstanding
> > > I/O
> > > 
> > > Hi William,
> > > 
> > > On 12/12/26 22:58, âWilliam Roche wrote:
> > > > From: William Roche <william.roche@oracle.com>
> > > > 
> > > > Hello,
> > > > 
> > > > I think I have identified a possible corruption bug on the VM reset
> > > > phase when the VM has a poisoned memory page, and I would like to have
> > > > your feedback about it:
> > > > 
> > > > When the VM memory is impacted by a hardware memory error, Qemu tracks
> > > > the poison locations, and is able to replace them with a clean memory
> > > > page on "VM reset". In other words, if the VM is rebooted, the
> > > > poisoned locations are replaced with new pages, calling
> > > > kvm_unpoison_all(), so that the VM can run with its full capacity
> > > > after the reboot.
> > > > 
> > > > The sequence is currently:
> > > >   main_loop_should_exit()
> > > >      pause_all_vcpus()
> > > >      qemu_system_reset(reason)
> > > >          pc_machine_reset()
> > > >              qemu_devices_reset(reason)
> > > >                  kvm_unpoison_all()
> > > >                      qemu_ram_remap() for each poison entry
> > > > 				[Discards/replaces the affected memory]
> > > >                  resettable_cold_reset_fn(sysbus)
> > > >                      device-tree reset traversal
> > > >                          virtio_pci_reset()
> > > >                              virtio_bus_reset()
> > > >                                  virtio_reset()
> > > >                                      virtio_set_status(vdev, 0)
> > > > 					[backend stop]
> > > > 
> > > > For vhost-scsi, that backend stop path is:
> > > >    vhost_scsi_set_status()
> > > >          vhost_scsi_stop()
> > > >              vhost_scsi_clear_endpoint()
> > > >                  VHOST_SCSI_CLEAR_ENDPOINT ioctl
> > > > 			[Kernel disconnects the endpoint
> > > > 			 and drains outstanding I/O]
> > > >              vhost_scsi_common_stop()
> > > >                  vhost_dev_stop()
> > > > 
> > > > For kernel vhost-net backed by TAP, it is:
> > > >    virtio_net_set_status()
> > > >          virtio_net_vhost_status()
> > > >              vhost_net_stop()
> > > >                  vhost_net_stop_one() for each queue pair
> > > >                      vhost_net_set_backend(fd = -1) for each queue
> > > >                          VHOST_NET_SET_BACKEND ioctl
> > > > 				[Kernel detaches and synchronizes
> > > > 				 backend I/O]
> > > >                      vhost_dev_stop()
> > > > 
> > > > As we can see, Qemu starts to pause all vcpus, so that the system is
> > > > "suspended" while we replace the memory.
> > > > But Some IO subsystems can continue to perform IOs even when the vCPUs
> > > > are suspended.
> > > > This would be the case for example with vhost_scsi and vhost_net or
> > > > VFIO.
> > > > 
> > > > But we can notice an ordering issue: the devices reset callback is
> > > > executed ater the kvm_unpoison_all() call.
> > > 
> > > I haven't looked at the patch, but this description reminded me a similar
> > > issue Eric fixed wrt reset ordering rules in general:
> > > https://lore.kernel.org/qemu-devel/20250218182737.76722-6-
> > > eric.auger@redhat.com/
> > > Committed as e39e3f8b8dea (with symptoms description). It seems a related
> > > precedent. Widening Cc list to developers involved with Eric series.
> > > 
> > > > A pending IO operation, referencing a memory area could still be
> > > > performed after the poisoned memory is fixed/replaced/remapped.
> > > > So imagine the case where this pending IO would take data from the
> > > > poisoned page location:
> > > > 	- Before the remapping, this IO would fail (the failure
> > > > 	  condition depends on the hardware/software stack used),
> > > > 	- but after the remapping, the IO could be reading data from the
> > > > 	  clean page replacing the poisoned one.
> > > > 	  Getting its data from a valid blank page,
> > > > 	  and leading to an IO corruption !
> > > 
> > > Note while looking at RAMBlockNotifier ("system/ramlist.h"), no callback
> > > for remap exist so we can not notify it... Can it be an issue with VFIO
> > > IOMMU after a reset/remap, CPU would use a new page but DMA still access
> > > the poisoned one?
> > 
> > I think this is not worse, at least we don't lead to IO corruption with
> > VFIO. But yes, we do stick with the poisoned page in VFIO.
> 
> 
> VFIO avoids the corruption on poisoned page, but the situation you describe
> looks a lot like a separate bug:
> If the backing page changes while that DMA mapping survives, CPU
> accesses can reach the replacement page while the device’s IOVA still
> targets the old page...
> In other words, after a memory error (that led to a VM crash, for example),
> the VFIO device memory access may be inconsistent after the reboot.   Isn't
> it ?

IIUC, unpoison falls into "uncoordinated discard" category (there's the
counter, ram_block_uncoordinated_discard_disabled_cnt).

Which means, I think we should check ram_block_discard_is_disabled() before
unpoison, and we need to skip if it's disabled.

> 
> 
> > > > Note that I haven't been able to create a test case showing a
> > > > corruption with this possible race condition.
> > > > 
> > > > 
> > > > The reset callback of a device stops, drains and reinitializes the
> > > > device.
> > > > 
> > > > So I'm suggesting to force a drain and flush of the block I/Os before
> > > > the page remapping only in the case where a poisoned page needs to be
> > > > replaced. And the reinitialization, loader and ROM restoration
> > > > continue to be performed after the memory replacement.
> > 
> > kvm_unpoison_all() is called in 'hold' phase, not clear if it's possible
> > to move outstanding DMA cancelling of those devices to 'enter' phase,
> > just like we moving vIOMMU reset to 'exit' phase. Not all devices need
> > to be moved, only those which can do DMA in parallel with reset.
> 
> As far as I understand it, a guest vIOMMU can change the situation, and a
> reset or subsequent guest reconfiguration could cause real DMA unmap and map
> operations for a memory range. A fresh map could pin the replacement
> backing, if the replacement has already been done.  But does it already work
> that way ?
> 
> I found the corruption problem with vhost_scsi and vhost_net where the VFIO
> DMA associated pinned page issue described above is not the same. Here the
> CPUs see the appropriate pages for both VM access from the vCPU and the
> virtio device. (So the inconsistency doesn't exist)
> 
> But the difficulty is still the same for VFIO and vhost_scsi or vhost_net:
> We have to drain and flush the pending I/Os, (quiece DMA, DMA mapping
> removal) before the memory replacement, and we have to reset the devices
> *after* the replacement, with their possible memory initialization, pining
> of the NEW memory, new mapping installation, and finally DMA is allowed
> again.
>  . A preparation step before the memory replacement,
>  . and a new initialization after the memory replacement.
> 
> 
> You are suggesting to create a DMA cancelling into the 'enter' phase, so I
> guess that this step would be a drain/flush/cancel of the pending I/Os, then
> a DMA quiece, DMA mapping removal before the current kvm_unpoison_all() call
> in 'hold' phase.
> 
> Unfortunately, QEMU has no single drain, flush, or cancel operation for an
> arbitrary set of devices.
> And I don't think that we have a new mapping installation step available in
> the code. So we would have to implement all the following new steps:
> 
>  1. drain/flush/cancel of the pending I/Os
>  2. DMA quiece, DMA mapping removal
>  3. new mapping installation, re-allowing DMA
> 
> 1 and 2 in 'enter' phase before kvm_unpoison_all() call in 'hold' phase.
> 3. after kvm_unpoison_all() call and before device reset in 'exit' phase.
> And all of this, only if a memory page had to be replaced.
> 
> Is it what needs to be done ?
> 
> I can see 3 possibilities to fix that:
> 
> A. maybe a simple method would be a adding a call to vm_stop() that will do
> the blk_drain and flush, transition all devices to STOP, at the beginning of
> the existing kvm_unpoison_all(), before the memory remapping (like I'm
> suggesting in the proposed commit).
> Of course there is still the unpin/unmap and remap steps that are needed:
> unpin/unmap between the vm_stop() and memory remapping, and DMA remapping
> right after the remap (still in the kvm_unpoison_all() function).
> 
> 
> B. On the other hand, a very quick (and inelegant) possibility is to *exit
> QEMU* in case of a memory remap is needed on VM reset (after an handled
> poisoning) *and*  VFIO or vhost is used.

Better not?  Quitting QEMU without admin quitting it sounds like the same
as QEMU crash, only if reset..

> 
> 
> C. Or do you prefer that a set of functions (different from the vm_stop()
> mechanism) is created of each missing steps ? Maybe a hook attached to each
> devices (so that it can take into account its specific possibilities).
> But this looks like a lot more work. Am I wrong on this ?
> 
> 
> Please let me know what direction I should adopt to fix both of these
> problems:
> 	- our possible I/O corruption for vhost virtio
> 	- our DMA unpin,unmap,remap needs for VFIO

According to reset.rst:

  DMA capable devices are expected to cancel all outstanding DMA operations
  during either 'enter' or 'hold' phases. IOMMUs are expected to reset
  during the 'exit' phase and this sequencing makes sure no outstanding DMA
  request will fault.

It looks to me we can do conditional unpoison in exit() phase, which means
when VFIO is there unpoison should be no-op and poisoned page will persist.

I'm not sure if there're other things that needs to order against the
unpoison, though, e.g. if something could use the new mapping, which need
to happen after unpoison.

Thanks,

> 
> Thanks in advance for your guidance.
> William.
> 
> 
> > > > The attached Patch forces a vm_stop before the memory remap, takes
> > > > note of it, and calls vm_prepare_start(false) to trigger the VM
> > > > state-change and prepare the VM to resume with resume_all_vcpus()
> > > > (only if vm_stop was used).
> > > > 
> > > > Could you please let me know what you think about this possible tiny
> > > > race condition and more importantly if my fixing approach is correct ?
> > > > 
> > > > If not, would you suggest another way to protect I/Os from poisoned
> > > > memory reset on reboot ?
> > > > 
> > > > Thanks in advance for your feedback.
> > > > William.
> > 
> 

-- 
Peter Xu
